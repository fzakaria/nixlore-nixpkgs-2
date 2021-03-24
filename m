From: "iazel" <iazel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Wed, 24 Mar 2021 11:22:37 +0000
Message-ID: <117116.c805742451@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-805742451
X-GitHub-Login: iazel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, not including `chromium` is indeed better! I thought that FHS meant it will be some sort of isolated environment ala `nix-shell --pure`, but I definitely misunderstood it xD
