From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.27 -> 1.5.28
Date: Tue, 18 Apr 2023 23:16:31 +0000
Message-ID: <218120.c1513901056@nixpkgs.nixlore.dev>
In-Reply-To: <218120@nixpkgs.nixlore.dev>
References: <218120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218120#issuecomment-1513901056
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased onto a base on which it actually builds (for some reason, even though ofborg succeeded, compilation failed locally).

also applied the upstream patch for https://github.com/NixOS/nixpkgs/issues/226526, which seems to resolve the issue
