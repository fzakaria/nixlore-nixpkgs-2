From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] poetry: mark insecure
Date: Sun, 12 Jun 2022 16:11:39 +0000
Message-ID: <176791.c1153221612@nixpkgs.nixlore.dev>
In-Reply-To: <176791@nixpkgs.nixlore.dev>
References: <176791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176791#issuecomment-1153221612
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ So you suggest we don't inform users of vulnerabilities?
Btw this wouldn't have happened if poetry was packaged using python3Packages instead of poetry2nix: https://github.com/NixOS/nixpkgs/pull/176310
