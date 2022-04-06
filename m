From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal: enable tests
Date: Wed, 06 Apr 2022 01:33:08 +0000
Message-ID: <167455.c1089630667@nixpkgs.nixlore.dev>
In-Reply-To: <167455@nixpkgs.nixlore.dev>
References: <167455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167455#issuecomment-1089630667
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't think this is worth it, better to upstream a patch that skips all of these if the `-short` flag is used.
