From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mouse-m908: init at 3.3
Date: Sat, 01 Jul 2023 14:36:59 +0000
Message-ID: <197661.r1508650870@nixpkgs.nixlore.dev>
In-Reply-To: <197661@nixpkgs.nixlore.dev>
References: <197661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197661#pullrequestreview-1508650870
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Okay so you have to add yourself in the `maintainers/maintainer-list.nix`, make this its own commit called `maintainers: add $nickname`
And add a entry for the package in `pkgs/top-level/all-packages.nix`.
Please also rename your pr and initial commit to: `mouse-m908: init at $version`

Thank you for you contribution this mostly looks good.
