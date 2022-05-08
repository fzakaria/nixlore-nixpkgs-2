From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 1.6.4 -> 1.6.6
Date: Sun, 08 May 2022 14:30:22 +0000
Message-ID: <172027.c1120429220@nixpkgs.nixlore.dev>
In-Reply-To: <172027@nixpkgs.nixlore.dev>
References: <172027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172027#issuecomment-1120429220
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left this as a draft because running nixpkgs-review on my M1 mac lead to some dependencies failing to build. At least one (nrpl, due to tcc) failed to build due to macOS incompatibility, but I thought it would be ideal to run nixpkgs-review on a linux box first. Happy to open this if CI tests or someone else is able to confirm it’s safe!
