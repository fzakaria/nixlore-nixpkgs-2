From: "brotherdust" <brotherdust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Sat, 30 Sep 2023 03:06:48 +0000
Message-ID: <257932.c1741641823@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1741641823
X-GitHub-Login: brotherdust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: the upstream change in jq 1.7 breaks all modules that use this function. Ran into this trying to stand up a gitlab instance today. Sad day. Not your fault. Just information. Thanks for everything!
