From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: build using GHC 9.4 to avoid kernel crash
Date: Wed, 24 May 2023 16:09:53 +0000
Message-ID: <233833.c1561486263@nixpkgs.nixlore.dev>
In-Reply-To: <233833@nixpkgs.nixlore.dev>
References: <233833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233833#issuecomment-1561486263
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my applications are also regularly crashing with that. But there is also a related kernel bug which produces similar crashes …

Anyway we should consider switching to ghc 9.4 soonish.
