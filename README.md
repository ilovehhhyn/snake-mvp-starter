# 🐍 Snake Game - Akash Network Deployment

A customizable Snake game with FastAPI backend, ready for deployment on Akash Network decentralized cloud.

## 📁 Project Structure

```
snake-mvp-starter/
├── app/
│   └── main.py           # FastAPI server serving the game
├── static/
│   ├── index.html        # Game UI and controls
│   ├── snake.js          # Game logic (HIGHLY CUSTOMIZABLE)
│   └── style.css         # Styling (THEME CUSTOMIZATION)
├── infra/
│   ├── Dockerfile        # Container configuration
│   └── deploy.yaml       # Akash deployment manifest
├── README.md
└── requirements.txt      # Python dependencies
```

## 🎨 Customization Guide

### Frontend Customization (Easy!)

All customization is in **`static/snake.js`** - look for the **"CUSTOMIZATION SECTION"** at the top:

#### Visual Customization
```javascript
// Change these values to customize your snake game:

// Grid and Size
const GRID_SIZE = 20;           // Make cells bigger/smaller
const CANVAS_SIZE = 400;        // Overall game size

// Game Speed
let GAME_SPEED = 100;           // Lower = faster (milliseconds)

// Colors (can also be changed via UI)
let SNAKE_COLOR = '#4CAF50';    // Your snake color
let FOOD_COLOR = '#FF5722';     // Food color
let BG_COLOR = '#1a1a1a';       // Background

// Snake Appearance
const SNAKE_BORDER = true;      // Add borders to snake segments
const SNAKE_BORDER_COLOR = '#2d6a2f';
const SNAKE_BORDER_WIDTH = 2;

// Food Appearance
const FOOD_SHAPE = 'circle';    // Options: 'circle', 'square', 'diamond'
const FOOD_GLOW = true;         // Glowing food effect
const FOOD_GLOW_COLOR = 'rgba(255, 87, 34, 0.5)';

// Grid Lines
const GRID_LINES = true;        // Show/hide grid
const GRID_LINE_COLOR = '#333';

// Scoring
const POINTS_PER_FOOD = 10;     // Points per food eaten
```

#### Theme Customization (CSS)

Edit **`static/style.css`** - look for the **"CUSTOMIZATION SECTION"**:

```css
:root {
    --primary-color: #4CAF50;      /* Main accent color */
    --secondary-color: #FF5722;    /* Secondary accent */
    --bg-dark: #0a0a0a;           /* Darkest background */
    --bg-medium: #1a1a1a;         /* Medium background */
    --bg-light: #2a2a2a;          /* Lightest background */
    --text-primary: #ffffff;       /* Primary text */
    --text-secondary: #b0b0b0;    /* Secondary text */
}
```

**Popular Themes:**

**Neon Blue:**
```css
--primary-color: #00d9ff;
--secondary-color: #ff00ff;
--bg-dark: #0a0014;
```

**Retro Green:**
```css
--primary-color: #00ff00;
--secondary-color: #ffff00;
--bg-dark: #000000;
```

**Sunset Orange:**
```css
--primary-color: #ff6b35;
--secondary-color: #f7931e;
--bg-dark: #1a0a00;
```

## 🚀 Quick Start (Local Testing)

### Prerequisites
- Python 3.11+
- Docker (for containerization)

### Run Locally

1. **Clone or download this repository**

2. **Install dependencies:**
```bash
pip install -r requirements.txt
```

3. **Run the server:**
```bash
python app/main.py
```

4. **Open your browser:**
```
http://localhost:8080
```

### Test with Docker

```bash
# Build the image
docker build -f infra/Dockerfile -t snake-game:latest .

# Run container
docker run -p 8080:8080 snake-game:latest

# Visit http://localhost:8080
```

## 🌐 Deploy to Akash Network

### Step 1: Prepare Your Docker Image

1. **Create a Docker Hub account** (if you don't have one): https://hub.docker.com/

2. **Build and push your image:**
```bash
# Build the image
docker build -f infra/Dockerfile -t snake-game:latest .

# Tag with your Docker Hub username
docker tag snake-game:latest YOUR_DOCKERHUB_USERNAME/snake-game:latest

# Login to Docker Hub
docker login

# Push to Docker Hub
docker push YOUR_DOCKERHUB_USERNAME/snake-game:latest
```

### Step 2: Update Deployment Configuration

Edit `infra/deploy.yaml` and replace `YOUR_DOCKERHUB_USERNAME` with your actual Docker Hub username:

```yaml
services:
  web:
    image: YOUR_DOCKERHUB_USERNAME/snake-game:latest
```

### Step 3: Deploy to Akash

1. **Install Akash CLI:**
```bash
# Follow instructions at: https://docs.akash.network/guides/install
```

2. **Set up your wallet:**
```bash
# Create or import a wallet with AKT tokens
akash keys add myawallet
# Fund it with AKT from an exchange
```

3. **Create deployment certificate:**
```bash
akash tx cert generate client --from mywallet
akash tx cert publish client --from mywallet
```

4. **Deploy:**
```bash
# From the project root directory
akash tx deployment create infra/deploy.yaml --from mywallet

# Check deployment status
akash query deployment list --owner YOUR_AKASH_ADDRESS

# Get deployment ID from the list, then:
akash query market lease list --owner YOUR_AKASH_ADDRESS

# Send manifest
akash provider send-manifest infra/deploy.yaml --from mywallet --dseq DEPLOYMENT_SEQUENCE --provider PROVIDER_ADDRESS

# Get your service URL
akash provider lease-status --from mywallet --dseq DEPLOYMENT_SEQUENCE --provider PROVIDER_ADDRESS
```

### Step 4: Access Your Game

Your game will be accessible at the URL provided by Akash (typically something like `http://provider.akash.network:PORT`)

## 🎮 How to Play

- **Controls:** Arrow Keys or WASD
- **Objective:** Eat food to grow and score points
- **Avoid:** Walls and your own tail
- **Customize:** Use the color pickers and speed selector in the UI

## 💰 Cost Estimation

Akash Network pricing is highly competitive:
- **Estimated cost:** $1-5 per month (depending on resource usage)
- **Resources in this config:** 0.5 CPU, 512MB RAM, 512MB storage
- Adjust in `deploy.yaml` under `profiles.compute.web.resources`

## 🔧 Troubleshooting

### Local Issues
- **Port already in use:** Change `PORT` in `app/main.py` or use `PORT=3000 python app/main.py`
- **Dependencies error:** Run `pip install -r requirements.txt` again

### Docker Issues
- **Build fails:** Ensure Docker is running and you're in the project root
- **Container won't start:** Check logs with `docker logs CONTAINER_ID`

### Akash Issues
- **Deployment fails:** Verify your deploy.yaml syntax and Docker image is public
- **No providers:** Increase your pricing in deploy.yaml
- **Can't access:** Check provider logs and ensure ports are correctly exposed

## 📝 License

MIT License - feel free to customize and deploy!

## 🤝 Contributing

This is a starter template - fork it and make it your own! Share your customizations!

## 🔗 Resources

- [Akash Network Docs](https://docs.akash.network/)
- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [Docker Hub](https://hub.docker.com/)

---

**Ready to deploy? Follow the steps above and get your Snake game on decentralized cloud! 🚀**
