From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xdp-tools: init at 1.2.5
Date: Sun, 04 Sep 2022 18:28:17 +0000
Message-ID: <185559.c1236392428@nixpkgs.nixlore.dev>
In-Reply-To: <185559@nixpkgs.nixlore.dev>
References: <185559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185559#issuecomment-1236392428
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I dared to "suggest" changes by pushing into your branch (fast-forward).

I'll be needing `libxdp` for `knot-dns` after `libbpf` gets updated in PR #187978, which is why I looked at the expression carefully and added myself as (another) maintainer.  (I had some local WIP version even before you submitted this PR.)
