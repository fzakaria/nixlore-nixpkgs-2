From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-sqlalchemy: add updateScript
Date: Tue, 03 Jan 2023 04:05:44 +0000
Message-ID: <207169.c1369376391@nixpkgs.nixlore.dev>
In-Reply-To: <207169@nixpkgs.nixlore.dev>
References: <207169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207169#issuecomment-1369376391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need this. [python-updates](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update-python-libraries), nixpkgs-update and nix-update all handle this fine without this.
