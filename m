From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 140 migration plan
Date: Wed, 20 Dec 2023 01:16:33 +0000
Message-ID: <258650.c1863692470@nixpkgs.nixlore.dev>
In-Reply-To: <258650@nixpkgs.nixlore.dev>
References: <258650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258650#issuecomment-1863692470
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two new PRs:
- https://github.com/NixOS/nixpkgs/pull/274591 is ready to be reviewed/merged. It enables https://github.com/NixOS/nixpkgs/pull/272395 in CI
- https://github.com/NixOS/nixpkgs/pull/275539 enforces new packages to use `pkgs/by-name`
