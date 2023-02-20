From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.tempest: add missing input
Date: Mon, 20 Feb 2023 11:32:46 +0000
Message-ID: <215993.c1436808721@nixpkgs.nixlore.dev>
In-Reply-To: <215993@nixpkgs.nixlore.dev>
References: <215993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215993#issuecomment-1436808721
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215993` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python311Packages.tempest

  1 package built:

- python310Packages.tempest

Python 3.11 failure will be fixed as soon as `gpgme` comes to `master`.
