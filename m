From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 29 Mar 2022 22:17:33 +0000
Message-ID: <160733.c1082424227@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1082424227
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj A if it's not a regression, we can probably just drop the case. If I recall correctly, you didn't alter the 8.10 expression which would explain it?
