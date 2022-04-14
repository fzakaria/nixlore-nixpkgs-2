From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Small_fix:_removed_redundant_"lib."_namespace_p?= =?utf-8?q?refix_because_"with_lib;"_is_already_=E2=80=A6?=
Date: Thu, 14 Apr 2022 11:17:07 +0000
Message-ID: <168616.c1099081258@nixpkgs.nixlore.dev>
In-Reply-To: <168616@nixpkgs.nixlore.dev>
References: <168616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168616#issuecomment-1099081258
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer the with lib gone over this (it's quite implicit and makes grepping harder), but I'm not sure how other modules look.
