From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bottles:_creating_a_non-custom_bottle_gets_stuck_on_"Settin?= =?utf-8?q?g_Windows_version=E2=80=A6"?=
Date: Mon, 04 Apr 2022 14:27:38 +0000
Message-ID: <167179.c1087629252@nixpkgs.nixlore.dev>
In-Reply-To: <167179@nixpkgs.nixlore.dev>
References: <167179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167179#issuecomment-1087629252
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this, however, I don't use `home-manager`
If you have no necessary data in bottles, can you remove `~/.local/share/bottles` and try again?
