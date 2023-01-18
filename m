From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.8-staging-2022-12-01_=E2=86=92?= =?utf-8?q?_2.1.8-staging-2023-01-10?=
Date: Wed, 18 Jan 2023 15:53:14 +0000
Message-ID: <207424.c1387297061@nixpkgs.nixlore.dev>
In-Reply-To: <207424@nixpkgs.nixlore.dev>
References: <207424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207424#issuecomment-1387297061
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER yes, but I forgot to bump in the Nix file

https://github.com/openzfs/zfs/commits/zfs-2.1.8-staging

Has commit log titles pointing to 6.1 and 6.2 support

~~And the meta actually says 6.1 on the branch: https://github.com/openzfs/zfs/blob/master/META~~ Sorry, that is actually on the main branch. The staging branch still points to 6.0 despite some 6.{1,2} commits showing up early.
