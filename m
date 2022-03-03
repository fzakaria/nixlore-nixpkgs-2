From: "nepet" <nepet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clightning: add darwin support
Date: Thu, 03 Mar 2022 12:38:22 +0000
Message-ID: <162395.c1058001343@nixpkgs.nixlore.dev>
In-Reply-To: <162395@nixpkgs.nixlore.dev>
References: <162395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162395#issuecomment-1058001343
X-GitHub-Login: nepet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @prusnak thanks, that suggestion worked.
> 
> @nepet please patch use postPatch to change the source instead of overriding the sed derivation.

If @prusnak s suggestion works, shall I add id? Someone else has to test this then tho.
