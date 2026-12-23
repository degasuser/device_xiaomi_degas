// Android 14 QPR1 (PixelExperience 14) libcodec2_hidl@1.0.so natively exports
// android::hardware::media::c2::V1_0::utils::objcpy(..., BufferPoolSender*).
// Keep this shared library as a lightweight no-op so DT_NEEDED in stock
// libcodec2_mtk_c2store.so resolves cleanly and forwards directly to
// libcodec2_hidl@1.0.so.
