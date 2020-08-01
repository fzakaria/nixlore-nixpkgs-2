From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5 + i3 ignore qt theme settings
Date: Sat, 01 Aug 2020 21:10:51 +0000
Message-ID: <94482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94482
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using `plasma5 + i3` session, the qt theme (and color scheme) is always set to default, even if you choose a different theme in systemsettings5.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable `plasma5` and `i3`
2. Login using `plasma5 + i3` session
3. Change the theme in the settings

**Expected behavior**
The Qt theme and colors should match the KDE settings.

**Notify maintainers**
@ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94482
