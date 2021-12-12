From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm: 0.94.1 -> 0.94.2
Date: Sun, 12 Dec 2021 16:55:04 +0000
Message-ID: <143572.c991932420@nixpkgs.nixlore.dev>
In-Reply-To: <143572@nixpkgs.nixlore.dev>
References: <143572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143572#issuecomment-991932420
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can build it fine on my M1 aarch64 machine but when I run `./result/bin/quake` in my terminal nothing happens. Not sure what I should be expecting though.

you need the paid quake asset files (it's a commerical game and quakespasm is an open source engine to run it) if you want to run the game. But I suppose `quake` should at least tell you something in the console output about this.
