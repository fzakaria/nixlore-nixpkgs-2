From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid hash validation at pkgs.fetchFromGitHub
Date: Fri, 01 Jan 2021 19:14:01 +0000
Message-ID: <99597.c753369945@nixpkgs.nixlore.dev>
In-Reply-To: <99597@nixpkgs.nixlore.dev>
References: <99597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99597#issuecomment-753369945
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I was sent here by CodeTriage)

I think @veprbl's answer sums this up as a "feature, not a bug". Or, it's really a necessary corollary of a feature of not re-downloading fixed-output derivations.

IMHO this issue can be closed.
