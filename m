From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: patch to fix xkb layout crash
Date: Mon, 24 Apr 2023 10:12:42 +0000
Message-ID: <227077.c1519843763@nixpkgs.nixlore.dev>
In-Reply-To: <227077@nixpkgs.nixlore.dev>
References: <227077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227077#issuecomment-1519843763
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone on the original issue mentioned it being broken on release-22.11 I think, so I figured it might be worth backporting.

I can do it manually instead, but I'll double check on the issue whether anyone wants it first. We are about to cut 23.05, so it's probably not that big a deal.
