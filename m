From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 08 Dec 2023 00:40:05 +0000
Message-ID: <177272.c1846322942@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1846322942
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde thank you so much for leading this effort! Are there any blockers preventing further progress on this PR?

I've been doing a somewhat ad-hoc version of this to allow for easier diagnoses of build failures, like so: https://github.com/NixOS/nixpkgs/blob/49cd2f2d1f1aeff17376d3ab52d4fc6e4caa7ed9/pkgs/development/python-modules/torch/default.nix#L118-L124

https://github.com/NixOS/nixpkgs/blob/49cd2f2d1f1aeff17376d3ab52d4fc6e4caa7ed9/pkgs/development/python-modules/torch/default.nix#L503

I would love to see this merged -- let me know if there's any way I can help!
