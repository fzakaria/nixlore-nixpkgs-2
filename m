From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_latest: 5.13.13 -> 5.14
Date: Mon, 30 Aug 2021 19:17:49 +0000
Message-ID: <136150.c908618474@nixpkgs.nixlore.dev>
In-Reply-To: <136150@nixpkgs.nixlore.dev>
References: <136150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136150#issuecomment-908618474
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had https://github.com/NixOS/nixpkgs/pull/136171 open to mark some modules incompatible.  I only tested free modules though — I think it can be left to users of the proprietary modules to maintain those expressions (as has happened successfully here — I would have just marked as broken, but users of the module are instead making it work!).
