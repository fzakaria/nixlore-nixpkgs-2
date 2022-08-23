From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 17:31:39 +0000
Message-ID: <183051.c1224415172@nixpkgs.nixlore.dev>
In-Reply-To: <183051@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1224415172
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: looks like jax is not a required dependency of etils anyhow? 

https://github.com/NixOS/nixpkgs/blob/6b34476e8009bbc4eeab0b0b52065c5ea6cf4537/pkgs/development/python-modules/etils/default.nix#L45-L59
