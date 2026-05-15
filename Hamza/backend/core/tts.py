"""
Hamza - TTS with edge-tts female voice
en-IN-NeerjaNeural = Indian English female
ur-PK-UzmaNeural   = Urdu female
"""
import asyncio, io

VOICES = {
    "en": "en-IN-NeerjaNeural",
    "ur": "ur-PK-UzmaNeural",
    "hi": "hi-IN-SwaraNeural",
}

def detect_language(text):
    if any("\u0600" <= c <= "\u06FF" for c in text): return "ur"
    if any("\u0900" <= c <= "\u097F" for c in text): return "hi"
    return "en"

async def _speak_async(text, lang):
    import edge_tts
    buf = io.BytesIO()
    voice = VOICES.get(lang, VOICES["en"])
    async for chunk in edge_tts.Communicate(text=text, voice=voice).stream():
        if chunk["type"] == "audio":
            buf.write(chunk["data"])
    buf.seek(0)
    return buf.read()

def tts_bytes(text, lang=None):
    lng = lang or detect_language(text)
    try:
        return asyncio.run(_speak_async(text, lng))
    except Exception as e:
        print(f"[TTS] {e}")
        return b""

def speak(text, lang="en"):
    pass  # legacy stub
