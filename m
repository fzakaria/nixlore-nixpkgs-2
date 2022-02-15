From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: add option for user-specified container dependencies
Date: Tue, 15 Feb 2022 22:47:16 +0000
Message-ID: <156509.c1040874404@nixpkgs.nixlore.dev>
In-Reply-To: <156509@nixpkgs.nixlore.dev>
References: <156509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156509#issuecomment-1040874404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be solvable by https://search.nixos.org/options?channel=unstable&show=systemd.targets.%3Cname%3E.after&from=0&size=50&sort=relevance&type=packages&query=systemd.targets.
