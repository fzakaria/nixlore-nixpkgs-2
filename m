From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphviz: 2.50.0 -> 3.0.0
Date: Sat, 28 May 2022 09:15:03 +0000
Message-ID: <174495.c1140219216@nixpkgs.nixlore.dev>
In-Reply-To: <174495@nixpkgs.nixlore.dev>
References: <174495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174495#issuecomment-1140219216
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, darwin breakage seems new

Ofborg is trying to build all the uncached deps because the pr targets staging but it fails due to high load.
