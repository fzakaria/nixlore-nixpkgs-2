From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vala:_0.56.7_=E2=86=92_0.56.9?=
Date: Mon, 03 Jul 2023 15:32:40 +0000
Message-ID: <241298.c1618678900@nixpkgs.nixlore.dev>
In-Reply-To: <241298@nixpkgs.nixlore.dev>
References: <241298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241298#issuecomment-1618678900
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building [libgtkflow*](https://notabug.org/grindhold/libgtkflow/src/c276040581dab26635acc6fe97cf0e79831d534c/libgtkflow4/meson.build#L93) (some ofborg builds are built against staging and timeout/failures are unrelated).

I also made https://github.com/NixOS/nixpkgs/commit/f62180dc81f22e12f0db93bcf6dab87c365c8eff which handles https://github.com/GNOME/vala/commit/ce20d8c318c954e4319a3357472b29768e6570b2 in a different way, leave a comment if you prefer that :joy:
