From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Mon, 30 May 2022 05:36:16 +0000
Message-ID: <174691.r988801059@nixpkgs.nixlore.dev>
In-Reply-To: <174691@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#pullrequestreview-988801059
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok yeah, I do like this one more, I guess.

Ofborg results also seem ok, it indeed refuses to build the rk3399 but does build the normal allwinner one.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
