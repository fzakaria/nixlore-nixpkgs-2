From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatext:_1.169.2_=E2=86=92_1.170.5,_fix_build?=
Date: Sat, 03 Sep 2022 07:56:07 +0000
Message-ID: <189229.c1236070545@nixpkgs.nixlore.dev>
In-Reply-To: <189229@nixpkgs.nixlore.dev>
References: <189229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189229#issuecomment-1236070545
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if `update.sh` is run again this change will be reverted?

No, `update.sh` will not update dependencies if there is no new CudaText release.
