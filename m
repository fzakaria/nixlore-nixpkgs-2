From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.8.3 -> 0.9.3
Date: Wed, 29 Sep 2021 15:25:22 +0000
Message-ID: <139915.c930283427@nixpkgs.nixlore.dev>
In-Reply-To: <139915@nixpkgs.nixlore.dev>
References: <139915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139915#issuecomment-930283427
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the failing test, it seems that the binary `help`, which is used to generate docs also sneaks into output.
