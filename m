From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Fri, 29 Jul 2022 09:47:18 +0000
Message-ID: <183613.c1199083396@nixpkgs.nixlore.dev>
In-Reply-To: <183613@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#issuecomment-1199083396
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should add warning that the `jwtSecretPath` option has been removed and that the `createLocally` option has be renamed to `createLocalDatabase`.
