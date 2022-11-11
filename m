From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 11 Nov 2022 20:15:30 +0000
Message-ID: <170215.c1312158704@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1312158704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, is there anything we can do to actually get this PR merged?

I think most people are pretty focused on the 22.11 release right now.

Since Hydra doesn't build binaries (except bootstrap-files) for powerpc64, this can wait until after ZHF.
