From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gmic:_3.2.0_=E2=86=92_3.2.1?=
Date: Sun, 19 Feb 2023 13:21:19 +0000
Message-ID: <217086.c1435988054@nixpkgs.nixlore.dev>
In-Reply-To: <217086@nixpkgs.nixlore.dev>
References: <217086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217086#issuecomment-1435988054
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this fixes darktable + photoprism, but there are lingering issues elsewhere. Someone on Matrix says Krita and GIMP are reliant on gmic-qt working which is a pretty big deal--otherwise I'd shrug and just mark gmic-qt as broken.
