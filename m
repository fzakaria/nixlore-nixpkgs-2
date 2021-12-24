From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: fix build against pyyaml-6.0
Date: Fri, 24 Dec 2021 22:19:31 +0000
Message-ID: <150902.r839992793@nixpkgs.nixlore.dev>
In-Reply-To: <150902@nixpkgs.nixlore.dev>
References: <150902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150902#pullrequestreview-839992793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use https://sourceforge.net/u/craigandrews/lirc/ci/8fab503abb3fdababb1875fdc2373afe8534770e/tree/python-pkg/lirc/database.py?barediff=fc67ec65075bd9309ab78ea7ced98143e2bd7889 with `fetchpatch`?
