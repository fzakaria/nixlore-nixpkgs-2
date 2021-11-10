From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine-staging: GTK3 Theming doesn't work
Date: Wed, 10 Nov 2021 10:59:28 +0000
Message-ID: <145339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145339
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
WIne Staging has a feature that allows to set the GTK3 theme for its UI. However, it doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open `winecfg`;
2. In the "Staging" tab, check "Enable GTK3 Theming", and Apply;
3. Nothing happens.

### Expected behavior
Wine would look like the GTK3 theme I set.

### Screenshots
![image](https://user-images.githubusercontent.com/40663462/141100633-c6dc9cad-7455-4132-9201-b7440a55bca2.png)
(Showing Thunar with Tela-dark theme in the background)

### Notify maintainers
@avnik @7c6f434c @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145339
