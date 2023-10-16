From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-check-by-name fails for `poetry2nix.mkPoetryApplication` packages created in `pkgs/by-name/`
Date: Mon, 16 Oct 2023 17:32:12 +0000
Message-ID: <261052.c1764949907@nixpkgs.nixlore.dev>
In-Reply-To: <261052@nixpkgs.nixlore.dev>
References: <261052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261052#issuecomment-1764949907
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the nice report regardless! The error message is really rather poor though, this should be improved. I opened https://github.com/NixOS/nixpkgs-check-by-name/issues/4 to track this
