From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: 10.97.4 -> 11.0.0
Date: Thu, 29 Sep 2022 17:14:06 +0000
Message-ID: <163415.c1262570381@nixpkgs.nixlore.dev>
In-Reply-To: <163415@nixpkgs.nixlore.dev>
References: <163415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163415#issuecomment-1262570381
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weirdly, this seems to break cqrlog (cc @SCOTT-HAMILTON). Other than that, it looks good.

Actually I get the same error building cqrlog on master (that is, if I don't use the binary cache), so this is probably good to go.
