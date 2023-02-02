From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rmfuse has insecure dependency
Date: Thu, 02 Feb 2023 18:10:50 +0000
Message-ID: <211705.c1414161435@nixpkgs.nixlore.dev>
In-Reply-To: <211705@nixpkgs.nixlore.dev>
References: <211705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211705#issuecomment-1414161435
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis Since rmfuse is packaged using poetry2nix you are basically the only one willing to update it or its dependencies. That's problematic given that you don't do so even two weeks after being notified of a vulnerability.
