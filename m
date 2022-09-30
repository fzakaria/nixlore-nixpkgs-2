From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: check if NIX_CC exists before using it
Date: Fri, 30 Sep 2022 13:28:16 +0000
Message-ID: <192943.c1263577176@nixpkgs.nixlore.dev>
In-Reply-To: <192943@nixpkgs.nixlore.dev>
References: <192943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192943#issuecomment-1263577176
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to test this PR. I built just cmake and verified that manual `cmake` invocation does not fail with my projects.
