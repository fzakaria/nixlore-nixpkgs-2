From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels: enable NINTENDO_FF
Date: Wed, 19 Jan 2022 10:36:31 +0000
Message-ID: <155387.c1016302485@nixpkgs.nixlore.dev>
In-Reply-To: <155387@nixpkgs.nixlore.dev>
References: <155387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155387#issuecomment-1016302485
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe since I'm here, I could also enable other HID devices force feedback?
All of these are not set on NixOS but are enabled on both Arch and Fedora:
CONFIG_JOYSTICK_PSXPAD_SPI_FF
CONFIG_LOGIG940_FF
CONFIG_NINTENDO_FF
CONFIG_PLAYSTATION_FF
CONFIG_GREENASIA_FF
