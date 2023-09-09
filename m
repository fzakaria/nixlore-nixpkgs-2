From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: nodePackages.prettierd
Date: Sat, 09 Sep 2023 23:35:57 +0000
Message-ID: <219761.c1712662386@nixpkgs.nixlore.dev>
In-Reply-To: <219761@nixpkgs.nixlore.dev>
References: <219761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219761#issuecomment-1712662386
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you think the project could add a package-lock.json ?

It already has a `yarn.lock` That can be used in combination with `fetchYarnDeps`.
