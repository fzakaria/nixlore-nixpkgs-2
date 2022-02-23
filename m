From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlang: weekly.2021.51 -> 2022.07
Date: Wed, 23 Feb 2022 11:59:21 +0000
Message-ID: <161333.c1048709245@nixpkgs.nixlore.dev>
In-Reply-To: <161333@nixpkgs.nixlore.dev>
References: <161333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161333#issuecomment-1048709245
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If hash is SRI format then you should include `sha256-` bit, so it fails to build.
