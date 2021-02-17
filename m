From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: Increase build timeout to 24h
Date: Wed, 17 Feb 2021 00:08:17 +0000
Message-ID: <113282.c780199345@nixpkgs.nixlore.dev>
In-Reply-To: <113282@nixpkgs.nixlore.dev>
References: <113282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113282#issuecomment-780199345
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that splitting things out comes at the cost of being unable to use the standard qt build phase. I don't have the full picture though, so I'll leave that decision to @NixOS/qt-kde
