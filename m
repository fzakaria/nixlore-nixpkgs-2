From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_coqPackages.ITree:_4.0.0_=E2=86=92_5.1.0?=
Date: Wed, 29 Mar 2023 12:52:47 +0000
Message-ID: <220042.c1488547835@nixpkgs.nixlore.dev>
In-Reply-To: <220042@nixpkgs.nixlore.dev>
References: <220042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220042#issuecomment-1488547835
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well spotted. Sorry about that.

I like the following fix most:
> override the ITree version when building VST 2.9 for Coq 8.13,
