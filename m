From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Set_resolveconf_to_localhost_only_when_the_user?= =?utf-8?q?_does_not_specify_any_=E2=80=A6?=
Date: Sat, 15 May 2021 13:57:42 +0000
Message-ID: <122843.c841662945@nixpkgs.nixlore.dev>
In-Reply-To: <122843@nixpkgs.nixlore.dev>
References: <122843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122843#issuecomment-841662945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah, I didn't realize there's this common issue due to `named` being a dual-purpose service in principle (authoritative and not).
