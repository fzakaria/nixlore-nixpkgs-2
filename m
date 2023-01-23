From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disable tpm-crb on riscv64
Date: Mon, 23 Jan 2023 21:14:36 +0000
Message-ID: <212268.c1400988611@nixpkgs.nixlore.dev>
In-Reply-To: <212268@nixpkgs.nixlore.dev>
References: <212268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212268#issuecomment-1400988611
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if we can specify "weak roots" for the module closure so situations like this are less painful.
