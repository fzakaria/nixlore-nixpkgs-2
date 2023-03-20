From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scalr-cli: init at 0.14.5
Date: Mon, 20 Mar 2023 03:53:31 +0000
Message-ID: <222132.c1475579478@nixpkgs.nixlore.dev>
In-Reply-To: <222132@nixpkgs.nixlore.dev>
References: <222132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222132#issuecomment-1475579478
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 nix-prefetch-url --unpack https://github.com/Scalr/scalr-cli/archive/refs/tags/v0.14.5.zip | xargs nix hash to-sri --type sha256 --extra-experimental-features nix-command
path is '/nix/store/l373f50z2wx0n3dl9rf3dq3ww22wrc4y-v0.14.5.zip'
sha256-X/fZDM1OYw1a0la8os9TFUrl1h5BnO+C40h2XH32vmw=
