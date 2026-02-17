# 🚀 QUICK START GUIDE - Snake Game on Akash

## ⚡ 3-Minute Deploy

### Option 1: Automated Deploy (Recommended)

```bash
# 1. Navigate to project
cd snake-mvp-starter

# 2. Run automated deploy script
./deploy.sh

# 3. Deploy to Akash (requires Akash CLI and AKT tokens)
akash tx deployment create infra/deploy.yaml --from YOUR_WALLET
```

### Option 2: Manual Deploy

```bash
# 1. Build Docker image
docker build -f infra/Dockerfile -t snake-game:latest .

# 2. Push to Docker Hub
docker tag snake-game:latest YOUR_USERNAME/snake-game:latest
docker push YOUR_USERNAME/snake-game:latest

# 3. Update infra/deploy.yaml (replace YOUR_DOCKERHUB_USERNAME)

# 4. Deploy to Akash
akash tx deployment create infra/deploy.yaml --from YOUR_WALLET
```

## 🎨 Customize Before Deploy

### Change Snake Color (snake.js, line 9)
```javascript
let SNAKE_COLOR = '#FF00FF';  // Pink snake!
```

### Change Food Shape (snake.js, line 19)
```javascript
const FOOD_SHAPE = 'diamond';  // Try: 'circle', 'square', 'diamond'
```

### Change Theme (style.css, line 5-12)
```css
:root {
    --primary-color: #00d9ff;    /* Neon blue theme */
    --secondary-color: #ff00ff;
    --bg-dark: #0a0014;
}
```

### Change Speed (snake.js, line 8)
```javascript
let GAME_SPEED = 50;  // Super fast! (lower = faster)
```

## 📦 What You Get

✅ Fully functional Snake game  
✅ Color customization UI  
✅ Speed controls  
✅ Score tracking with localStorage  
✅ Responsive design  
✅ Docker containerized  
✅ Akash-ready deployment  
✅ Health check endpoint  

## 💵 Estimated Costs

**Akash Network:** ~$2-5/month for this configuration

**Alternatives:**
- AWS/GCP: ~$10-20/month
- Heroku: ~$7/month
- DigitalOcean: ~$5/month

**Akash advantage:** Decentralized, censorship-resistant, competitive pricing

## 🔍 File Overview

| File | Purpose | Customize? |
|------|---------|-----------|
| `static/snake.js` | Game logic | ⭐ YES - Main customization file |
| `static/style.css` | Styling/theme | ⭐ YES - Theme colors here |
| `static/index.html` | UI structure | Maybe - Layout changes |
| `app/main.py` | FastAPI server | Rarely - Backend logic |
| `infra/Dockerfile` | Container config | No - Unless adding deps |
| `infra/deploy.yaml` | Akash manifest | YES - Resource/pricing |
| `requirements.txt` | Python deps | No - Unless adding libs |

## 🎯 Common Customizations

### Make it Multiplayer
Add WebSocket support in `app/main.py`:
```python
from fastapi import WebSocket
# ... implement game state synchronization
```

### Add Power-ups
In `snake.js`, add new food types:
```javascript
const powerUp = { x: 5, y: 5, type: 'speed' };
// Add logic to handle different food types
```

### Change Grid Size
In `snake.js`:
```javascript
const GRID_SIZE = 30;        // Bigger cells
const CANVAS_SIZE = 600;     // Bigger canvas
```

### Add Sound Effects
Add to `index.html`:
```html
<audio id="eatSound" src="/static/eat.mp3"></audio>
<audio id="gameOverSound" src="/static/gameover.mp3"></audio>
```

Then in `snake.js`:
```javascript
document.getElementById('eatSound').play();
```

## 🐛 Troubleshooting

**"Port already in use"**  
→ Change port: `PORT=3000 python app/main.py`

**"Image not found on Akash"**  
→ Make sure Docker image is public on Docker Hub

**"No bids from providers"**  
→ Increase max price in `deploy.yaml`

**"Game too fast/slow"**  
→ Adjust `GAME_SPEED` in `snake.js` (default: 100ms)

**"Colors not changing in UI"**  
→ Check browser console, may need hard refresh (Ctrl+Shift+R)

## 📚 Learn More

- **Akash Docs:** https://docs.akash.network/
- **FastAPI:** https://fastapi.tiangolo.com/
- **Canvas API:** https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API

---

**Questions?** Check the full README.md for detailed instructions!
