From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maigret: 0.4.3 -> 0.4.4
Date: Tue, 04 Oct 2022 08:41:16 +0000
Message-ID: <194216.c1266604999@nixpkgs.nixlore.dev>
In-Reply-To: <194216@nixpkgs.nixlore.dev>
References: <194216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194216#issuecomment-1266604999
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled the failing test `test_asyncio_progressbar_executor` on darwin.
Upstream issue: https://github.com/soxoj/maigret/issues/679
