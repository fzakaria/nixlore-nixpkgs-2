From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 06:29:21 +0000
Message-ID: <217058.r1304723937@nixpkgs.nixlore.dev>
In-Reply-To: <217058@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#pullrequestreview-1304723937
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

simavr's test firmwares build and run so I would say that avr-gcc is in good shape.

Somewhat annoying that it gets built twice though.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
