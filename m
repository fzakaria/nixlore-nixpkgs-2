From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: init at unstable-2020-10-03
Date: Fri, 09 Oct 2020 17:40:58 +0000
Message-ID: <100090.c706315194@nixpkgs.nixlore.dev>
In-Reply-To: <100090@nixpkgs.nixlore.dev>
References: <100090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100090#issuecomment-706315194
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not the biggest fan of having many downstream packages of scikit. They usually release subtle breaking changes. The codebase surface is massive. And they've caused me several hours of looking into why certain bumps are breaking builds/tests.
