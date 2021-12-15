From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox high memory usage
Date: Wed, 15 Dec 2021 07:43:05 +0000
Message-ID: <150674.c994439692@nixpkgs.nixlore.dev>
In-Reply-To: <150674@nixpkgs.nixlore.dev>
References: <150674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150674#issuecomment-994439692
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for reporting this. I assume this is related to our source builds having disabled jemalloc quite recently. I submitted a PR to rectify that. PTAL.

memory consumption went back down for me.
