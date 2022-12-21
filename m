From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find libffmpeg.so
Date: Wed, 21 Dec 2022 16:24:14 +0000
Message-ID: <104340.c1361616053@nixpkgs.nixlore.dev>
In-Reply-To: <104340@nixpkgs.nixlore.dev>
References: <104340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104340#issuecomment-1361616053
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the nix version of Discord uses the discord vendored version of `ffmpeg.so`. It's located in `$out/opt/Discord/`
