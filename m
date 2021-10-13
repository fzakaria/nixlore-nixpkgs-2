From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa (+stdenv / meson): fix cross-compilation support w/ llvm
Date: Wed, 13 Oct 2021 20:50:38 +0000
Message-ID: <138569.c942710169@nixpkgs.nixlore.dev>
In-Reply-To: <138569@nixpkgs.nixlore.dev>
References: <138569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138569#issuecomment-942710169
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to go! Sway also builds with this patch: https://github.com/Mindavi/nixpkgs/commit/4cc1d7e25b3f20248a8e446cc07ad65d289204f2, and xwayland builds fine too, giving some more confidence in that this works as intended
