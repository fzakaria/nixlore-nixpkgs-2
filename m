From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_'=C3=A7'_character_does_not_work_anymore_on_"US,_intl.,_wit?= =?utf-8?q?h_dead_keys"_keyboard_layout?=
Date: Tue, 27 Jun 2023 16:44:39 +0000
Message-ID: <239415.c1609881755@nixpkgs.nixlore.dev>
In-Reply-To: <239415@nixpkgs.nixlore.dev>
References: <239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239415#issuecomment-1609881755
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gather that section of documentation was not helpful to you then. I think it should be possible to select a standard layout that addresses your needs, perhaps with [`services.xserver.layout`](https://search.nixos.org/options?show=services.xserver.layout&query=xserver.layout).
Arguably this should be easier to find, easier to link to and this should work out of the box, e.g. by using the "calamares" installer.
