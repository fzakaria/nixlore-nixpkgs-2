From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulseaudio: fix build on x86_64-darwin
Date: Tue, 10 May 2022 10:12:39 +0000
Message-ID: <172307.c1122195047@nixpkgs.nixlore.dev>
In-Reply-To: <172307@nixpkgs.nixlore.dev>
References: <172307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172307#issuecomment-1122195047
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 172307` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- anki
- dolphin-emu-beta
- dolphin-emu-primehack
- dolphinEmuMaster
- gnome2.libcanberra-gtk2
- libpulseaudio-vanilla
- mnemosyne
- retro-gtk
- rootbar
- shattered-pixel-dungeon

  2 packages failed to build:

- imgbrd-grabber
- libcanberra

  10 packages built:

- castty
- gnomeExtensions.sound-output-device-chooser
- libcanberra-gtk3
- libpulseaudio
- libsoundio
- moc
- projectm
- pulsemixer
- rhvoice
- roc-toolkit
