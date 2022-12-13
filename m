From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: install desktop item and icons, optional libadwaita
Date: Tue, 13 Dec 2022 16:22:28 +0000
Message-ID: <205632.c1348977485@nixpkgs.nixlore.dev>
In-Reply-To: <205632@nixpkgs.nixlore.dev>
References: <205632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205632#issuecomment-1348977485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also an option to build against libadwaita, but upstream disables this by default, so we should too.

Why though? Nix has no redistribution problems like when downloading the precompiled binary. If it works then it should just be enabled with no option.
