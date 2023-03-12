From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDunePackage: fix doc installation
Date: Sun, 12 Mar 2023 11:15:45 +0000
Message-ID: <220592.r1336005878@nixpkgs.nixlore.dev>
In-Reply-To: <220592@nixpkgs.nixlore.dev>
References: <220592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220592#pullrequestreview-1336005878
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not work for all versions of dune:

> dune: unknown option `--docdir'.

> Usage: dune install [OPTION]... [PACKAGE]...

> Try `dune install --help' or `dune --help' for more information.
