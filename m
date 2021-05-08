From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.arrow: 1.0.3 -> 1.1.0
Date: Sat, 08 May 2021 11:03:49 +0000
Message-ID: <121481.c835296739@nixpkgs.nixlore.dev>
In-Reply-To: <121481@nixpkgs.nixlore.dev>
References: <121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121481#issuecomment-835296739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/release-engineers We shouldn't ship `python3Packages.arrow_1` in 21.05. Should we let this go to staging despite breaking changes being disallowed or should we just take the part that removes `arrow_1` without the update?
