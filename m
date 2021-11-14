From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk2:_2.24.32_=E2=86=92_2.24.33?=
Date: Sun, 14 Nov 2021 21:52:28 +0000
Message-ID: <138797.c968370402@nixpkgs.nixlore.dev>
In-Reply-To: <138797@nixpkgs.nixlore.dev>
References: <138797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138797#issuecomment-968370402
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems 2.24.33 is missing commit https://gitlab.gnome.org/GNOME/gtk/-/commit/69135bcfe3c6e907e3dfed23d97eae9abfd782bc which actually adds support for the later macOSes. GIMP still can't build on macOS.
