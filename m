From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools: add distutils patch to support cross-compilation
Date: Sun, 17 Jul 2022 05:57:31 +0000
Message-ID: <173435.c1186412423@nixpkgs.nixlore.dev>
In-Reply-To: <173435@nixpkgs.nixlore.dev>
References: <173435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173435#issuecomment-1186412423
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Yes this PR is sufficient to cross compile a lot of Python packages (e.g. lxml, btrfs-progs, ...) for NixOS-22.05.
