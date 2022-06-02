From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: fix build with rustc 1.61
Date: Thu, 02 Jun 2022 14:56:56 +0000
Message-ID: <175952.c1144963999@nixpkgs.nixlore.dev>
In-Reply-To: <175952@nixpkgs.nixlore.dev>
References: <175952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175952#issuecomment-1144963999
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather wait for an upstream rustc release, or at least some more confirmation from rust/llvm people that those are the right patches and we won't break other things by merging them (also it'll take a staging cycle to get out)
