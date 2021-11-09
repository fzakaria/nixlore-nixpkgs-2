From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkml: bump to unreleased version for test suite fix
Date: Tue, 09 Nov 2021 17:35:17 +0000
Message-ID: <145071.c964377656@nixpkgs.nixlore.dev>
In-Reply-To: <145071@nixpkgs.nixlore.dev>
References: <145071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145071#issuecomment-964377656
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least it passes its own test suite. Regarding deletion, we'd want to hear from the maintainer.

Yeah sure, let's wait from @costrouc until it answers what it thinks.

However we should always assume that the maintainer is no active anymore, and eventually take a decision even if the maintainer doesn't answer.

Still, considering that the package is broken since 2021-01-03 (so we had at least one full stable release with this package broken), I don't think anyone will care too much if we remove this.
