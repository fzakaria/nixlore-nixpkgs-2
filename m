From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python3Packages.humanize: fix missing dependency
Date: Wed, 31 Mar 2021 17:40:51 +0000
Message-ID: <118153.c811281321@nixpkgs.nixlore.dev>
In-Reply-To: <118153@nixpkgs.nixlore.dev>
References: <118153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118153#issuecomment-811281321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needs a motivation. Cleanups are not really worth backporting otherwise.

The package does not work because setuptools is missing.
