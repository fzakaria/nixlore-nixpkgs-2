From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[staging]_ffmpeg:_ffmpeg=5F4_=E2=86=92_ffmpeg?= =?utf-8?q?=5F5?=
Date: Mon, 06 Mar 2023 07:38:24 +0000
Message-ID: <218309.c1455612057@nixpkgs.nixlore.dev>
In-Reply-To: <218309@nixpkgs.nixlore.dev>
References: <218309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218309#issuecomment-1455612057
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 the packages were already broken; that's unrelated to ffmpeg. It's just that I noticed they were broken because they depend on ffmpeg transitively which causes them to show up as "changed" in nixpkgs-review of course.
