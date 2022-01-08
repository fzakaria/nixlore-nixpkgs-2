From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Sat, 08 Jan 2022 08:37:02 +0000
Message-ID: <153825.c1007915858@nixpkgs.nixlore.dev>
In-Reply-To: <153825@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#issuecomment-1007915858
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separated test into 2 independent to make it resource efficient and parallel as it was suggested by @Synthetica9 and added `passthru.tests` into `teleport` as per @pennae 🙂 Thanks again! Now it's ready to merge 💯
