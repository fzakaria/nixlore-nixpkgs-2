From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btrfs-progs: build from source, not release tarball
Date: Thu, 03 Jun 2021 15:04:14 +0000
Message-ID: <124974.c853940275@nixpkgs.nixlore.dev>
In-Reply-To: <124974@nixpkgs.nixlore.dev>
References: <124974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124974#issuecomment-853940275
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels a bit small for a full RFC.

It is larger than NixOS/RFCs#45 — which took quite some time to build at least a universally resigned attitude that nothing in it is bad enough to block. Global-impact changes are worth an RFC, small is good. And there will be scope creep to fight here, just believe me on that.

>The decision should be part of NixOS/rfcs#89.

Please no. A project to collect some data for packages, and a project to shift our approach to building the packages. These do not really depend on each other, and so should not block each other or come as a bundle. GitHub is bad enough at handling large discussions to avoid mixing two discussions that can be just as easily separated.
