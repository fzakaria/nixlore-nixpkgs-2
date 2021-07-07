From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Wed, 07 Jul 2021 13:58:34 +0000
Message-ID: <129426.c875627848@nixpkgs.nixlore.dev>
In-Reply-To: <129426@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#issuecomment-875627848
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc vault maintainers @rushmorem @lnl7 @offlinehacker @pradeepchhetri @Chili-Man 

Nitpick: this adds `services.vault-agent` whereas the commit and PR call it `vault`. Maybe change that to `vault-agent`?
