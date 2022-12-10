From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Sat, 10 Dec 2022 17:59:36 +0000
Message-ID: <196133.c1345348593@nixpkgs.nixlore.dev>
In-Reply-To: <196133@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#issuecomment-1345348593
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed everything execpt `linux` -> `x86_64-linux` since I think it is misleading to mark arch-independent code as `x86_64` and `aarch64`.
