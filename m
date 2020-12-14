From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.cryptography: 2.9.2 -> 3.3.1
Date: Mon, 14 Dec 2020 10:31:27 +0000
Message-ID: <106792.r551236997@nixpkgs.nixlore.dev>
In-Reply-To: <106792@nixpkgs.nixlore.dev>
References: <106792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106792#pullrequestreview-551236997
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM and this approach seems like a good idea.

But I hope that NixOps 2.0 will be released before the next stable release because this'll likely only delay the inevitable (Cryptography 3.3.x might also break, become "insecure", etc. at some point).

Reviewed-by: primeos <primeos@users.noreply.github.com>
