From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a new package to nodePackages takes hours (node2nix is slow)
Date: Mon, 05 Feb 2024 14:36:49 +0000
Message-ID: <198651.c1927147151@nixpkgs.nixlore.dev>
In-Reply-To: <198651@nixpkgs.nixlore.dev>
References: <198651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198651#issuecomment-1927147151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ia known issue and was one of the reasons why we are moving to buildNpmPackage.
