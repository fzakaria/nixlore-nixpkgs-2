From: "Triatomine" <Triatomine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segmentation fault \ For many non-NixOS "Apps" \ "Linux Distros" without systemd (Slackware)
Date: Wed, 08 Jun 2022 23:41:24 +0000
Message-ID: <176965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176965
X-GitHub-Login: Triatomine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Segmentation fault for many non-NixOS "Apps"
For "Linux Distros" without systemd like (Slackware)

Many "Apps" have: Segmentation fault
Here is just a couple of "Apps" submitted:
kodi = Media center
xfe = MS-Explorer like file manager for X
 
Most "Apps" do not have:  Segmentation fault
But many "Apps" have: Segmentation fault

### Steps To Reproduce

1. Install Linux Distro that does not have systemd like (Slackware)

2. Install Nix via the [single-user installation] For:
non-NixOS via the terminal

3. Install kodi On non-NixOS
Name: kodi Version: 19.4

4. Execute kodi from terminal

### Expected behavior
Segmentation fault

#######################################
#######################################

### Steps To Reproduce

1. Install Linux Distro that does not have systemd like (Slackware)

2. Install Nix via the [single-user installation] For:
non-NixOS via the terminal

3. Install xfe On non-NixOS
Name: xfe Version: 1.42

4. Execute xfe from terminal

### Expected behavior
Segmentation fault

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176965
