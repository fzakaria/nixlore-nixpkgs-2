From: "Turmaxx" <Turmaxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stage 1 Boot Failed for NixOS
Date: Fri, 28 Jul 2023 17:21:50 +0000
Message-ID: <245912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245912
X-GitHub-Login: Turmaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to replicate my system to another laptop so I installed the Plasma ISO. 

## Describing the bug
When booting using a USB drive, NixOS boot does not get past stage 1 of its boot to then go the stage 2, later land at a graphical installer when you can install NixOS.

## Steps to reproduce
1. [You can click here if you want to install the ISO and run it in a VM or something.](https://channels.nixos.org/nixos-23.05/latest-nixos-plasma5-x86_64-linux.iso)
2. Burn into onto a USB stick how ever you like or use a VM.
3. Wait

## Expected Behavior
past stage 1 and stage 2 boot process and land at graphical installer.

## Screenshot of Bug
![](https://media.discordapp.net/attachments/1041929183724589058/1134532183332237524/IMG_5058.jpg?width=496&height=662)

I have tried formatting my USB stick and burning the ISO on it again and again hopes of installing. Any help would be appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245912
