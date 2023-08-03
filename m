From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: daisyui
Date: Thu, 03 Aug 2023 23:03:18 +0000
Message-ID: <247043.c1664742888@nixpkgs.nixlore.dev>
In-Reply-To: <247043@nixpkgs.nixlore.dev>
References: <247043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247043#issuecomment-1664742888
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream repo has no `package-lock.json` (https://github.com/saadeghi/daisyui/discussions/2217) so I suppose we would have to maintain one, and use that in `postPatch`. Are there other ways?
