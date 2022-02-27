From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.*: Bump to newer commit
Date: Sun, 27 Feb 2022 17:41:05 +0000
Message-ID: <154465.c1053626631@nixpkgs.nixlore.dev>
In-Reply-To: <154465@nixpkgs.nixlore.dev>
References: <154465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154465#issuecomment-1053626631
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvmPackages_git.stdenv` builds with https://github.com/NixOS/nixpkgs/pull/162101 but some other packages are broken - it'll have to do for now.
It does fix the `chromiumBeta` issue.
