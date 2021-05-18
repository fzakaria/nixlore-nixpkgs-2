From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wally-cli:_remove_unnecessary_line_(zsa/wally-c?= =?utf-8?q?li/pulls/1_has_long_been_m=E2=80=A6?=
Date: Tue, 18 May 2021 06:30:47 +0000
Message-ID: <122730.c842887143@nixpkgs.nixlore.dev>
In-Reply-To: <122730@nixpkgs.nixlore.dev>
References: <122730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122730#issuecomment-842887143
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that was fixed by https://github.com/zsa/wally-cli/commit/0cf3dd904c5d67278d04182debb310c370754da6, so once we bump our version or apply that patch we should be good. (The CI is still building the 2.0.0 tag since this PR hasn't changed that)
