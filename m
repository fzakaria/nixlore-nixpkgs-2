From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3:_Add_manpage_symlink_to_fix_=E2=80=98ma?= =?utf-8?q?n_python=E2=80=99?=
Date: Tue, 18 Jul 2023 13:41:13 +0000
Message-ID: <153527.c1640251544@nixpkgs.nixlore.dev>
In-Reply-To: <153527@nixpkgs.nixlore.dev>
References: <153527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153527#issuecomment-1640251544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Add `share/man/man1/python.1.gz` → `python3.1.gz` symlink to fix `man python`

I disagree with this change. python usually means python2.

but I am going to carry over the other change because currently there still exists a dead symlink.

Closing in favor of #244162
