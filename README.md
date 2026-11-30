# Host CC – CloudNexus Scripts & Tools

This folder contains all scripts and documentation for the CloudNexus project.

---

## 📁 Files Included

| File | Description |
|------|-------------|
| `change_account.ps1` | PowerShell script to rename a local Windows account and change its password |
| `install_and_push.ps1` | Installs Git (if missing) and pushes this folder to GitHub |
| `change_password_commands.txt` | Quick-reference list of PowerShell password/username commands |
| `README.md` | This file |

---

## 🚀 How to Use

### Change Windows Account Username & Password

1. Open **PowerShell as Administrator**
2. Run:
   ```powershell
   & "C:\path\to\host cc\change_account.ps1"
   ```
3. Follow the prompts:
   - Enter current account name
   - Enter new account name
   - Enter new password (typed securely)

---

### Push to GitHub

1. Open **PowerShell as Administrator**
2. Run:
   ```powershell
   & "C:\path\to\host cc\install_and_push.ps1"
   ```
3. Enter your GitHub credentials when prompted (use a Personal Access Token as password)

---

## 🔐 Dev Preview Server Credentials

The CloudNexus dev-preview server (`server/dev-preview.js`) uses environment variables:

```powershell
$env:DEV_USER = "admin"       # your username
$env:DEV_PASS = "YourPass123" # your password
node server\dev-preview.js
```

Access at: http://127.0.0.1:3080

---

## 📌 Notes

- All scripts must be run as Administrator on Windows
- Git must be installed to use `install_and_push.ps1`
- GitHub repo: https://github.com/jeshikoJ/host.git
