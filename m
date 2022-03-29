From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run pytest tests in parallel for dm-haiku, optax, tensorflow-datasets, flax
Date: Tue, 29 Mar 2022 18:15:08 +0000
Message-ID: <166163.c1082220556@nixpkgs.nixlore.dev>
In-Reply-To: <166163@nixpkgs.nixlore.dev>
References: <166163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166163#issuecomment-1082220556
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should use `$NIX_BUILD_CORES` instead of `auto`.

Ok, fixed in the latest series of commits!
