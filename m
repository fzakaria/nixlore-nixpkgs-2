From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turtlevcs: init at 0.6
Date: Thu, 02 Nov 2023 22:15:37 +0000
Message-ID: <257062.c1791638619@nixpkgs.nixlore.dev>
In-Reply-To: <257062@nixpkgs.nixlore.dev>
References: <257062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257062#issuecomment-1791638619
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason you choose the by name category?

It is recommended in the [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) (since #237439 was merged). When using the pkgs/by-name hierarchy there is no need to modify all-packages.nix.
