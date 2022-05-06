From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2: fix cross-compilation
Date: Fri, 06 May 2022 01:35:54 +0000
Message-ID: <171705.c1119186562@nixpkgs.nixlore.dev>
In-Reply-To: <171705@nixpkgs.nixlore.dev>
References: <171705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171705#issuecomment-1119186562
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can do better by switching to cmake, https://github.com/NickCao/nixpkgs/commit/b4c6b4e21360b0129d180700d8d3dcf69eaa00a6, it also greatly simplifies the packaging.
