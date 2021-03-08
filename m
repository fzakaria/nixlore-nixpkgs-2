From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.13 -> 2.3.14, dovecot_pigeonhole: 0.5.13 -> 0.5.14
Date: Mon, 08 Mar 2021 14:50:43 +0000
Message-ID: <115153.c792806505@nixpkgs.nixlore.dev>
In-Reply-To: <115153@nixpkgs.nixlore.dev>
References: <115153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115153#issuecomment-792806505
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > usually we prefer to have only one file touched per commit
> 
> we do?

That's my best interpretation from previous commits that I've seen, and https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes. There's obvious exceptions for e.g. changing ``all-packages.nix`` and the ``/package_name/default.nix`` files, or treewide changes.
