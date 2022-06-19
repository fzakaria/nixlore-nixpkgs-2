From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Sun, 19 Jun 2022 21:28:16 +0000
Message-ID: <178191.c1159813659@nixpkgs.nixlore.dev>
In-Reply-To: <178191@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#issuecomment-1159813659
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, was cleaning up branches and deleted this one by accident. Didn't mean to close.

Adding a `copyKernels` option (and also `storePath` for completeness) seems fine. I've done that.
