From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update fcitx5 and its plugins
Date: Mon, 11 Jul 2022 13:58:10 +0000
Message-ID: <180244.c1180443541@nixpkgs.nixlore.dev>
In-Reply-To: <180244@nixpkgs.nixlore.dev>
References: <180244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180244#issuecomment-1180443541
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update [libime](https://github.com/fcitx/libime/commit/1adb14eb0617ef0eb0f07ad99684f43ca8a4395c) as well. 
There is a new release after you open the pr which fixes a build issue and this package is used by chinese-addons.

By the way, fcitx5-rime is fine for me now. It can input chinese. 你好~
