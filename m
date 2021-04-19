From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsync: init at 0.6.6
Date: Mon, 19 Apr 2021 17:34:21 +0000
Message-ID: <119884.c822647889@nixpkgs.nixlore.dev>
In-Reply-To: <119884@nixpkgs.nixlore.dev>
References: <119884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119884#issuecomment-822647889
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, should I add an alias like `pgsync = rubyPackages.pgsync` on `top-level/all-packages`?

(EDIT: It is already on `pkgs/top-level/ruby-packages.nix`)
