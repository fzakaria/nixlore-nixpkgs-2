From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Sat, 09 Jan 2021 15:16:40 +0000
Message-ID: <108018.c757303391@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-757303391
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might take some creativity to coerce `xorg.conf` into nix attributes... but if you could it would be the basis for a great module.
