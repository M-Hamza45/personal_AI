<div align="center">

<img src="https://img.shields.io/badge/Hamza-AI%20Assistant-7c3aed?style=for-the-badge&logo=robot&logoColor=white"/>
<img src="https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
<img src="https://img.shields.io/badge/FastAPI-0.110%2B-009688?style=for-the-badge&logo=fastapi&logoColor=white"/>
<img src="https://img.shields.io/badge/Groq-Llama%203.3%2070B-F55036?style=for-the-badge&logo=groq&logoColor=white"/>
<img src="https://img.shields.io/badge/Edge--TTS-Female%20Voice-a78bfa?style=for-the-badge"/>

# 🤖 Hamza — AI Assistant

**Aapka personal AI assistant — voice aur text se baat karo, apps kholo, web search karo, WhatsApp bhejo aur bahut kuch.**

[🚀 Quick Start](#-quick-start) • [✨ Features](#-features) • [📁 Structure](#-project-structure) • [🔑 API Keys](#-api-keys) • [🛠 Commands](#-commands)

</div>

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🎤 **Voice Input** | Continuous mic listening — bolte jao, baar baar sunta hai |
| 🔊 **Female TTS** | `en-IN-NeerjaNeural` female voice (edge-tts, no API) |
| 🧠 **AI Brain** | Groq + Llama 3.3 70B — super fast responses |
| 🌐 **Web Search** | Real-time internet search |
| 💬 **WhatsApp** | Voice ya text se message bhejo |
| 🎵 **YouTube** | Music aur videos chalao |
| 🖥 **App Launcher** | Chrome, VS Code, Notepad, Spotify, aur bahut kuch |
| ⚙️ **System Control** | Volume, brightness, lock, shutdown |
| 🌍 **Multi-language** | English, Urdu, Hindi — auto detect |
| 🎨 **Glassmorphism UI** | Animated orb, dark theme, beautiful dashboard |

---

## 🚀 Quick Start

### Prerequisites
- Python **3.10+**
- Google **Chrome** browser (voice recognition ke liye)
- Windows 10/11 (system tools ke liye)

### Step 1 — Clone the repo
```bash
git clone https://github.com/YOUR_USERNAME/hamza-ai-assistant.git
cd hamza-ai-assistant
```

### Step 2 — Install dependencies
```bash
pip install -r requirements.txt
```

> **PyAudio error aaye to:**
> ```bash
> pip install pipwin
> pipwin install pyaudio
> ```

### Step 3 — Setup API Keys
`.env` file mein apni keys daalo:
```env
GROQ_API_KEY=your_groq_api_key_here
```

> 🔑 **Groq API Key free milti hai:** [console.groq.com](https://console.groq.com) → Sign up → API Keys

### Step 4 — Run
```bash
python backend/main.py
```

### Step 5 — Open in Chrome
```
http://127.0.0.1:8000
```

> ⚠️ **Zaroori:** Voice ke liye **Google Chrome** use karo. Firefox mein voice recognition kaam nahi karta.

---

## 📁 Project Structure

```
hamza-ai-assistant/
│
├── backend/
│   ├── main.py               ← FastAPI server (entry point)
│   ├── assistant.py          ← Main assistant logic
│   ├── config.py             ← All settings & configuration
│   ├── responses.py          ← Response templates
│   │
│   ├── core/
│   │   ├── llm.py            ← Groq + Llama 3.3 70B (AI brain)
│   │   ├── tts.py            ← edge-tts female voice
│   │   ├── stt.py            ← Speech-to-Text
│   │   └── wake_word.py      ← Wake word detection
│   │
│   └── tools/
│       ├── apps.py           ← App launcher (Chrome, VS Code, etc.)
│       ├── web_search.py     ← Web search
│       ├── whatsapp.py       ← WhatsApp integration
│       ├── media.py          ← YouTube / media player
│       ├── system.py         ← Volume, brightness, shutdown
│       └── registry.py      ← Tool registry
│
├── frontend/
│   ├── index.html            ← Main UI page
│   ├── css/
│   │   └── style.css         ← Glassmorphism dark theme
│   └── js/
│       ├── app.js            ← Main app logic + voice recognition
│       ├── orb.js            ← Animated canvas orb
│       └── websocket.js      ← WebSocket connection
│
├── .env                      ← API keys (git mein nahi jayega)
├── .env.example              ← Template for others
├── .gitignore
├── requirements.txt
└── README.md
```

---

## 🔑 API Keys

### Groq API Key (Required — Free)
Groq pe Llama 3.3 70B **completely free** hai.

1. [console.groq.com](https://console.groq.com) pe jao
2. Free account banao (GitHub se bhi sign up ho sakta hai)
3. **API Keys** section mein jao
4. **Create API Key** click karo
5. `.env` mein paste karo:
```env
GROQ_API_KEY=gsk_xxxxxxxxxxxxxxxxxxxx
```

### SerpAPI Key (Optional — Web Search ke liye)
1. [serpapi.com](https://serpapi.com) pe jao
2. Free account banao (100 searches/month free)
3. `.env` mein daalo:
```env
SERPAPI_KEY=your_serpapi_key_here
```

---

## 🎤 Voice — Kaise Use Karein

| Action | Tarika |
|--------|--------|
| 🟢 Voice ON | Mic button click karo — green glow aayegi |
| 🔴 Voice OFF | Dobara mic button click karo |
| 🔁 Continuous | Ek sentence ke baad automatic restart — baar baar bol sakte ho |
| ⌨️ Text | Input box mein type karo + Enter |

---

## 🛠 Commands Examples

### Apps Open Karna
```
"Open Chrome"          → Chrome opens
"Open Notepad"         → Notepad opens
"Open VS Code"         → VS Code opens
"Open Calculator"      → Calculator opens
"Open Spotify"         → Spotify opens
"Open File Explorer"   → Explorer opens
```

### Web Search
```
"Search for latest AI news"
"What is the weather in Karachi today"
"Who is Elon Musk"
"Search Python tutorials"
```

### WhatsApp
```
"Send WhatsApp to Ali saying I will be late"
"Message Hamza on WhatsApp Hello brother"
```

### YouTube / Music
```
"Play Shape of You on YouTube"
"Play lo-fi music"
"Play Atif Aslam songs"
```

### System Control
```
"Volume up"           → Volume increase
"Volume down"         → Volume decrease
"Mute"                → Mute karo
"Increase brightness" → Brightness up
"Lock the computer"   → Computer lock
"Shutdown"            → Shutdown
```

### General Chat
```
"Tell me a joke"
"What can you do?"
"What time is it?"
"Translate hello in Urdu"
"Mujhe kuch batao" (Urdu mein jawab milega)
```

---

## ⚙️ Configuration — `backend/config.py`

| Setting | Default | Description |
|---------|---------|-------------|
| `TTS_VOICE_EN` | `en-IN-NeerjaNeural` | English female voice |
| `TTS_VOICE_UR` | `ur-PK-UzmaNeural` | Urdu female voice |
| `TTS_VOICE_HI` | `hi-IN-SwaraNeural` | Hindi female voice |
| `GROQ_MODEL` | `llama-3.3-70b-versatile` | LLM model |
| `SERVER_HOST` | `127.0.0.1` | Server address |
| `SERVER_PORT` | `8000` | Server port |
| `ASSISTANT_NAME` | `Hamza` | Assistant naam |

---

## 🔧 Troubleshooting

### ❌ Server start nahi ho raha
```bash
# Check if port 8000 is in use
netstat -ano | findstr :8000
# Kill the process
taskkill /PID <pid_number> /F
```

### ❌ Voice kaam nahi kar raha
- ✅ Chrome browser use karo
- ✅ Browser mein mic permission allow karo (address bar mein lock icon)
- ✅ `localhost` ya `127.0.0.1` pe hi kaam karta hai

### ❌ TTS (awaaz) nahi aa rahi
```bash
pip install edge-tts --upgrade
# Test karo:
edge-tts --voice "en-IN-NeerjaNeural" --text "Hello Hamza" --write-media test.mp3
```

### ❌ Groq API error
- `.env` mein `GROQ_API_KEY` check karo
- [console.groq.com](https://console.groq.com) pe key valid hai verify karo

### ❌ PyAudio install nahi ho raha
```bash
pip install pipwin
pipwin install pyaudio
```

---

## 🛠 Tech Stack

| Layer | Technology |
|-------|-----------|
| Backend | Python 3.10+, FastAPI, WebSocket |
| AI / LLM | Groq API — Llama 3.3 70B (Free) |
| Voice Output | Microsoft edge-tts (Female Neural) |
| Voice Input | Web Speech API (Chrome) |
| Frontend | HTML5, CSS3, Vanilla JS, Canvas |
| System Tools | pycaw, psutil, screen-brightness-control |
| WhatsApp | pywhatkit |

---

## 📜 License

MIT License — Free to use, modify and distribute.

---

<div align="center">

**Made with ❤️ by Hamza**

*"Hello! I am Hamza's assistant. How can I help you?"*

</div>
