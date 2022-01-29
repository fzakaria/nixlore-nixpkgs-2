From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qMasterPassword: 1.2.2 -> git master
Date: Sat, 29 Jan 2022 17:59:07 +0000
Message-ID: <157282.c1024958156@nixpkgs.nixlore.dev>
In-Reply-To: <157282@nixpkgs.nixlore.dev>
References: <157282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157282#issuecomment-1024958156
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

(and I think the preferred convention splitting them between `pname` and `version` is `pkgname-unstable` and `2014-09-13`)
