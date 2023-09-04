From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Mon, 04 Sep 2023 00:35:16 +0000
Message-ID: <247245.c1704454802@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1704454802
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the first thing to try is `cython_3` and or updating `pydantic`

`ipadic` and `uamqp` don't have this issue
