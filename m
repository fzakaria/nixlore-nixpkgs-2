From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma Mobile With Pipewire
Date: Wed, 16 Feb 2022 22:26:11 +0000
Message-ID: <160385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160385
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

I would love to enable and test Plasma Mobile on my system.
However, the `services.xserver.desktopManager.plasma5.mobile.enable`
option conflicts with Pipewire (which does have Pulseaudio compatibility).

I am not willing to go back to standalone Pulseaudio, so I am locked out of that option.

### Maintainers

@ttuegel @vandenoever @nyanloutre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160385
