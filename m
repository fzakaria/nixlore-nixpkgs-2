From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.27 -> 1.5.28
Date: Wed, 19 Apr 2023 01:58:19 +0000
Message-ID: <218120.c1514027173@nixpkgs.nixlore.dev>
In-Reply-To: <218120@nixpkgs.nixlore.dev>
References: <218120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218120#issuecomment-1514027173
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like ofborg failed on x86_64-linux because parallel builds are busted (but there is also a commit to fix it). Ref: https://github.com/ibus/ibus/issues/2501
