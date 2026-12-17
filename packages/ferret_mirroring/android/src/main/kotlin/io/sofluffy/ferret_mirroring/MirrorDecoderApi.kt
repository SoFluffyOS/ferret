package io.sofluffy.ferret_mirroring

import android.util.Log
import io.flutter.view.TextureRegistry
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.launch
import java.util.concurrent.ConcurrentHashMap

/**
 * Dart's H.264 decoders on Android: one [H264Decoder] per Flutter texture
 * (a SurfaceProducer), so several feeds play at once. Flutter may take a
 * surface away while the app is in the background; decoding waits for the
 * next one and asks for a keyframe then.
 */
internal class MirrorDecoderApi(
    private val textures: TextureRegistry,
    private val flutterApi: MirrorDecoderFlutterApi,
    private val scope: CoroutineScope,
) : MirrorDecoderHostApi {
    private val decodings = ConcurrentHashMap<Long, Decoding>()

    override fun create(): Long {
        val created = textures.createSurfaceProducer()
        created.setSize(DEFAULT_SIDE, DEFAULT_SIDE)
        val decoding = Decoding(created.id(), created)
        decodings[created.id()] = decoding
        created.setCallback(object : TextureRegistry.SurfaceProducer.Callback {
            override fun onSurfaceAvailable() {
                decoding.decoder.setSurface(created.surface)
            }

            override fun onSurfaceCleanup() {
                decoding.decoder.setSurface(null)
            }
        })
        return created.id()
    }

    override fun configure(textureId: Long, sps: ByteArray, pps: ByteArray) {
        val decoding = decodings[textureId] ?: throw FlutterError("no-texture", "create() comes first")
        val size = SpsSize.parse(sps) ?: throw FlutterError("bad-sps", "The parameter sets can't be read")
        val producer = decoding.producer
        if (producer.width != size.codedWidth || producer.height != size.codedHeight) {
            producer.setSize(size.codedWidth, size.codedHeight)
        }

        decoding.told = null
        decoding.decoder.configure(sps, pps)
        decoding.decoder.setSurface(producer.surface)
    }

    override fun decode(textureId: Long, data: ByteArray, ptsUs: Long, keyframe: Boolean) {
        decodings[textureId]?.decoder?.decode(data, ptsUs, keyframe)
    }

    override fun dispose(textureId: Long) {
        decodings.remove(textureId)?.release()
    }

    /** Lets go of every texture, when the plugin is detached. */
    fun disposeAll() {
        for (id in decodings.keys.toList()) {
            dispose(id)
        }
    }

    /** Reading the texture back isn't done here: there is no picture to save. */
    override suspend fun savePicture(textureId: Long, path: String): Boolean = false

    override fun canFullScreen(): Boolean = false

    override fun isFullScreen(): Boolean = false

    override fun setFullScreen(fullScreen: Boolean) {}

    /** One texture and the decoder drawing into it. */
    private inner class Decoding(
        val id: Long,
        val producer: TextureRegistry.SurfaceProducer,
    ) : H264Decoder.Listener {
        val decoder = H264Decoder(this)

        /** The size last told to Dart. */
        @Volatile
        var told: SpsSize? = null

        fun release() {
            decoder.release()
            producer.release()
            told = null
        }

        override fun onPicture(ptsUs: Long, size: SpsSize) {
            val newSize = told != size
            told = size
            val handlesCrop = producer.handlesCropAndRotation()
            scope.launch {
                try {
                    if (newSize && handlesCrop) {
                        flutterApi.onBufferSize(id, size.width.toLong(), size.height.toLong(), 0, 0)
                    }

                    if (newSize && !handlesCrop) {
                        flutterApi.onBufferSize(
                            id,
                            size.codedWidth.toLong(),
                            size.codedHeight.toLong(),
                            size.cropLeft.toLong(),
                            size.cropTop.toLong(),
                        )
                    }

                    flutterApi.onDecoded(id, ptsUs, size.width.toLong(), size.height.toLong())
                } catch (error: Throwable) {
                    Log.w(TAG, "Dart did not take a picture", error)
                }
            }
        }

        override fun onError(status: Int) {
            scope.launch {
                try {
                    flutterApi.onDecodeError(id, status.toLong())
                } catch (error: Throwable) {
                    Log.w(TAG, "Dart did not take a decoder error", error)
                }
            }
        }
    }

    companion object {
        private const val TAG = "FerretMirrorDecoder"
        private const val DEFAULT_SIDE = 16
    }
}
