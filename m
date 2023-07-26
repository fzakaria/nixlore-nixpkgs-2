From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore 4.1.0 segfault on launch
Date: Wed, 26 Jul 2023 19:20:35 +0000
Message-ID: <244409.c1652359161@nixpkgs.nixlore.dev>
In-Reply-To: <244409@nixpkgs.nixlore.dev>
References: <244409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244409#issuecomment-1652359161
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still crashes on new user and with `QT_QPA_PLATFORM=wayland`.

Could it be an issue with KDE? Like somehow MuseScore's qt libraries are conflicting with KDE's?
