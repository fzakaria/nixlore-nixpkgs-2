From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lemmy-{server,ui}_0.18.2_=E2=86=92_0.18.3?=
Date: Thu, 03 Aug 2023 09:45:09 +0000
Message-ID: <246620.c1663655819@nixpkgs.nixlore.dev>
In-Reply-To: <246620@nixpkgs.nixlore.dev>
References: <246620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246620#issuecomment-1663655819
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, thanks for creating this issue!
if you want to generate an update yourself next time, lemmy has an update script
you can run `./pkgs/servers/web-apps/lemmy/update.py`
this is how I generated https://github.com/NixOS/nixpkgs/pull/246940
if you have time to test of course, it's always appreciated.
