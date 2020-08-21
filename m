From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: install man pages
Date: Fri, 21 Aug 2020 07:21:49 +0000
Message-ID: <95835.c678087495@nixpkgs.nixlore.dev>
In-Reply-To: <95835@nixpkgs.nixlore.dev>
References: <95835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95835#issuecomment-678087495
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is strange. Maybe your information in `./maintainers/maintainers-list.nix` is outdated.

Maintainers need to be added to the [maintainers team](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) of the GitHub NixOS organization. Otherwise, they are not auto-added as reviewers to PRs. Maintainers were automatically invited to this team, but the invite script has been turned off a while ago, due to problems caused by changes in how GitHub handles invitations. See: https://discourse.nixos.org/t/join-the-package-maintainer-team/3751/37 and https://github.com/NixOS/rfcs/pull/39 .
