From: "remi-gelinas" <remi-gelinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wezterm
Date: Mon, 15 May 2023 18:05:50 +0000
Message-ID: <231291.c1548320803@nixpkgs.nixlore.dev>
In-Reply-To: <231291@nixpkgs.nixlore.dev>
References: <231291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231291#issuecomment-1548320803
X-GitHub-Login: remi-gelinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this is fixed I've replaced the `nixpkgs` derivation with the [MacOS universal binary](https://github.com/remi-gelinas/rosetta/blob/trunk/packages/wezterm-bin/default.nix). Working great so far.
