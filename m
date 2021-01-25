From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tup: fusermount not setuid when using nix-shell --pure
Date: Mon, 25 Jan 2021 01:21:39 +0000
Message-ID: <107516.c766481806@nixpkgs.nixlore.dev>
In-Reply-To: <107516@nixpkgs.nixlore.dev>
References: <107516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107516#issuecomment-766481806
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added a wiki page detailing this issue https://nixos.wiki/wiki/Tup .

there are now *multiple* mismatches between the assumptions of nixos and the assumptions of tup.
