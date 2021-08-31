From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Tue, 31 Aug 2021 15:59:44 +0000
Message-ID: <135948.r742915818@nixpkgs.nixlore.dev>
In-Reply-To: <135948@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#pullrequestreview-742915818
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python modules have their home in `pkgs/development/python-modules/`

Could you please squash the commits for the package (keep the one for `maintainer-list.nix`)?

- `maintainers/maintainer-list.nix` -> `maintainers: add flexagoon`
- `pkgs/development/python-modules/protonu/defult.nix` - > `python3Packages.protonup: init at 0.1.4`
