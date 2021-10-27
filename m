From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Wed, 27 Oct 2021 21:51:06 +0000
Message-ID: <142301.c953337867@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-953337867
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the details, I'm not sure.

Unfortunately I'm also not, some time ago I saw that `pynacl` was failing to cross compile and after a bit of trial and error got a working version. This is simply the treewide version of that patch. I've tested all that I can, but would still appreciate someone with real knowledge on python cross compilation to take a look and give their thoughts
