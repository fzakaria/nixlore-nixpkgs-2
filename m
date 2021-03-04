From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: 2.25.0 -> 2.25.1
Date: Thu, 04 Mar 2021 02:48:57 +0000
Message-ID: <113515.c790245753@nixpkgs.nixlore.dev>
In-Reply-To: <113515@nixpkgs.nixlore.dev>
References: <113515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113515#issuecomment-790245753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `python2.pkgs.requests`. I know we don't care about Python 2, but it breaks `nixops` for example.

I marked requests for python2 broken in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/requests/default.nix
