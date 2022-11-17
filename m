From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kdenlive: cannot set pitch compensation because "MLT must be compiled with the rubberband library"
Date: Thu, 17 Nov 2022 17:54:16 +0000
Message-ID: <201654.c1318999346@nixpkgs.nixlore.dev>
In-Reply-To: <201654@nixpkgs.nixlore.dev>
References: <201654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201654#issuecomment-1318999346
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I mixed up `mlt/default.nix` and `mlt/qt5.nix`. Seems it can be fixed easily, will send a PR.
