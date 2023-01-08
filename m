From: "42triangles" <42triangles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp fails to build
Date: Sun, 08 Jan 2023 18:49:29 +0000
Message-ID: <206958.c1374901816@nixpkgs.nixlore.dev>
In-Reply-To: <206958@nixpkgs.nixlore.dev>
References: <206958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206958#issuecomment-1374901816
X-GitHub-Login: 42triangles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue and used the work around from x418, but after I got an error due to it not finding `readline6` when updating today I tried removing the workaround, and this issue seems to now be fixed as far as I can tell.
