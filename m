From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libclang: init at 16.0.6
Date: Thu, 02 Nov 2023 12:33:49 +0000
Message-ID: <255974.c1790644694@nixpkgs.nixlore.dev>
In-Reply-To: <255974@nixpkgs.nixlore.dev>
References: <255974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255974#issuecomment-1790644694
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't seen this PR when I made mine, but there is a derivation for `python3Packages.libclang` that uses our own `llvmPackages.libclang` in #261113
