From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS GNOME Installation Bug
Date: Sat, 08 Jul 2023 18:56:01 +0000
Message-ID: <242321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242321
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am experiencing a bug when installing NixOS (GNOME). All of my previous installations were perfect, but when I try to install nixos-gnome-23.05.1784.d8bb6c681cf-x86_64-linux.iso, the GNOME desktop environment (DE) starts glitching. I even tried the second option from the boot menu, but it only helped temporarily. After the installer finishes and the PC reboots, I am unable to use it because the GNOME DE continues to glitch.
Thanks for your time!

### Steps To Reproduce
Steps to reproduce the behavior
1    Download the NixOS (GNOME) ISO image.
2    Boot from the ISO image.
3    Select the "Install NixOS" option. (It starts glitching the moment the GNOME DE shows up.)
4    Follow the on-screen instructions to install NixOS. (That is the second option from the boot menu installer.)
5    After the installation is complete, reboot the PC.
6    The GNOME DE will start glitching.

### Expected behavior
The GNOME DE should start up and run smoothly.

### Additional context
The GNOME DE starts glitching and is unusable.

Version:

NixOS 23.05

Thank you for your time!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242321
