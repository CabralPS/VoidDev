# API Configuration

## Getting API Keys

### Anthropic (Claude)

1. Visit https://console.anthropic.com
2. Sign up / Login
3. Go to "Get API Keys"
4. Create new key
5. Copy and store securely

**Pricing:** Pay per token

---

### OpenAI

1. Visit https://platform.openai.com
2. Sign up / Login
3. Go to API Keys section
4. Create new secret key
5. Copy and store securely

**Pricing:** Pay per token

---

### NVIDIA

1. Visit https://build.nvidia.com
2. Sign up / Login
3. Go to API section
4. Generate API key
5. Copy and store securely

**Pricing:** Free tier available, then pay per token

---

### Z.ai (Zhipu)

1. Visit https://open.bigmodel.cn
2. Sign up / Login
3. Go to API Console
4. Create API key
5. Copy and store securely

**Pricing:** Pay per token

---

### OpenRouter

1. Visit https://openrouter.ai
2. Sign up / Login
3. Go to Keys section
4. Create new key
5. Copy and store securely

**Pricing:** Aggregates multiple providers

---

## Configuring in Open WebUI

### Method 1: Environment Variables

Create `.env` file:

```bash
WEBUI_SECRET_KEY=your-secret-key-change-this
OPENAI_API_KEY=sk-...
ANTHROPIC_API_KEY=sk-ant-...
NVIDIA_API_KEY=nvapi-...
ZAI_API_KEY=...
OPENROUTER_API_KEY=...
```

Start with:

```bash
docker compose --env-file .env up -d
```

### Method 2: UI Configuration

1. Open http://localhost:3000
2. Go to Settings (gear icon)
3. Navigate to "Connections" or "API"
4. Add each API key
5. Click "Save"

---

## Security Best Practices

1. **Never commit API keys** to git
2. **Use environment variables** when possible
3. **Rotate keys periodically**
4. **Monitor usage** in provider dashboards
5. **Set spending limits** where available
6. **Use separate keys** for development/production

---

## Testing Connections

```bash
# Test OpenAI
curl https://api.openai.com/v1/models \
  -H "Authorization: Bearer $OPENAI_API_KEY"

# Test Anthropic
curl https://api.anthropic.com/v1/models \
  -H "X-API-Key: $ANTHROPIC_API_KEY"

# Test NVIDIA
curl https://integrate.api.nvidia.com/v1/models \
  -H "Authorization: Bearer $NVIDIA_API_KEY"
```