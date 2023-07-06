From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 19:53:41 +0000
Message-ID: <241741.c1624231409@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624231409
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is another problem to solve, which has to do with Zig applications that fetch external dependencies in order to build. Such dependencies should be provided by nix, when building a nix package. I do not have a proposed solution to this problem yet, but let us work together on that in the future. I suggest that we focus on these other CLI arguments first and then go from there.

By this you mean system libraries or zig libraries?
