From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Tue, 20 Jun 2023 05:24:25 +0000
Message-ID: <231513.c1598137766@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1598137766
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be useful for repackaging, reducing the size of `nodePackages` and for numerous unmet package requests (I'm guessing nobody is terribly keen on adding to `nodePackages` and I can't blame them). Just a few examples that I came across: #180968 #207708 #170254 #226535.
