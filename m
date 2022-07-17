From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] python3Packages.setuptools: add distutils patch to support cross-compilation
Date: Sun, 17 Jul 2022 00:03:13 +0000
Message-ID: <181734.c1186343836@nixpkgs.nixlore.dev>
In-Reply-To: <181734@nixpkgs.nixlore.dev>
References: <181734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181734#issuecomment-1186343836
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is the stable branch, is it worth making this conditional on a cross platform to avoid the mass rebuild?
