From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gzip:_use_hiPrio_to_avoid_clashes_with_ncompres?= =?utf-8?q?s,_see_https://github.=E2=80=A6?=
Date: Thu, 11 Nov 2021 17:27:58 +0000
Message-ID: <141275.c966485507@nixpkgs.nixlore.dev>
In-Reply-To: <141275@nixpkgs.nixlore.dev>
References: <141275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141275#issuecomment-966485507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #141509

I assume this fixed this PR.
If not please make ncompress lowPrio. I'd rather not mess with gzip.
