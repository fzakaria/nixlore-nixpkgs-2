From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libspatialindex:_1.8.5_=E2=86=92_1.9.3?=
Date: Sun, 04 Sep 2022 09:38:54 +0000
Message-ID: <189409.c1236299232@nixpkgs.nixlore.dev>
In-Reply-To: <189409@nixpkgs.nixlore.dev>
References: <189409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189409#issuecomment-1236299232
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Likely due to the switch to cmake. However, I am not very experienced in fixing `pkgsStatic` issues.

Fixed in upstream: https://github.com/libspatialindex/libspatialindex/pull/183. Static build works now with this patch.
