From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-23.05]: syncthingtray: 1.4.1 -> 1.4.5
Date: Sat, 26 Aug 2023 21:21:08 +0000
Message-ID: <251657.c1694503832@nixpkgs.nixlore.dev>
In-Reply-To: <251657@nixpkgs.nixlore.dev>
References: <251657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251657#issuecomment-1694503832
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oish wait, I revert my approval. According to ofborg I think you need to also update the `qtutilities` dependency, and I also suspect you'd need to maybe update `cpp-utilities`.
