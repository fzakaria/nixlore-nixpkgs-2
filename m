From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rathole: init at 0.4.3
Date: Mon, 15 Aug 2022 03:27:46 +0000
Message-ID: <185388.c1214576358@nixpkgs.nixlore.dev>
In-Reply-To: <185388@nixpkgs.nixlore.dev>
References: <185388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185388#issuecomment-1214576358
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs the `Security` framework to build on Darwin.

See for example the [rates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/rates/default.nix) package.
