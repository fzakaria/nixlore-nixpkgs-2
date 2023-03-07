From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.10-unstable-2023-01-24_?= =?utf-8?q?=E2=86=92_2.1.10-unstable-2023-03-02?=
Date: Tue, 07 Mar 2023 08:13:29 +0000
Message-ID: <215259.c1457734855@nixpkgs.nixlore.dev>
In-Reply-To: <215259@nixpkgs.nixlore.dev>
References: <215259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215259#issuecomment-1457734855
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I have only tested on 6.1.11, 6.1.12, 6.1.13, 6.1.14, & 6.1.15. [META](https://github.com/openzfs/zfs/blob/zfs-2.1.10-staging/META) still says max is 6.1, but the precedence I have seen so far is that it's one of the last things that gets updated. New tags are usually developed against the next kernel version though. Seeing the timing, I wouldn't be surprised to see 2.1.10 cut very soon.
