# 语音识别流程
- 语音采集原始PCM数据
- 分帧
- 加窗口
- FFT傅里叶变换
- Mel频谱变换 Mel Filterbank
- 送入LLM encode
- LLM推理
- LLM输出token
- token decode输出文字