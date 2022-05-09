From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Mon, 09 May 2022 20:31:05 +0000
Message-ID: <172230.c1121550576@nixpkgs.nixlore.dev>
In-Reply-To: <172230@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#issuecomment-1121550576
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 172230` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- anki
- imgbrd-grabber
- mnemosyne
- projectm
- retro-gtk
- rootbar
- shattered-pixel-dungeon

  11 packages failed to build:

- castty
- gnomeExtensions.sound-output-device-chooser
- libcanberra
- libcanberra-gtk2
- libcanberra-gtk3
- libpulseaudio
- libsoundio
- moc
- pulsemixer
- rhvoice
- roc-toolkit
