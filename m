From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio impure, causes glibc errors
Date: Tue, 31 May 2022 16:57:11 +0000
Message-ID: <175290.c1142386289@nixpkgs.nixlore.dev>
In-Reply-To: <175290@nixpkgs.nixlore.dev>
References: <175290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175290#issuecomment-1142386289
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course it will go away, but that is the whole point of running NixOS in the first place. The 2022.11 version of esphome was broken so I just tried running the master version and this was broken as well for a different reason. The whole point of nixpkgs/nixos is to run contained reproduceable programs. Otherwise I can safe myself the headache nix brings as well '-)
