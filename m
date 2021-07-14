From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-riscv64-unknown-linux-gnu build failure
Date: Wed, 14 Jul 2021 14:17:28 +0000
Message-ID: <130121.c879932434@nixpkgs.nixlore.dev>
In-Reply-To: <130121@nixpkgs.nixlore.dev>
References: <130121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130121#issuecomment-879932434
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` result tells that the package broke in 166948d4794be5c56c6279bf580ac416b1bcf022 from #123989 by @Mic92
