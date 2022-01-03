From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell-updates] Packages fail with a linker error on darwin
Date: Mon, 03 Jan 2022 12:36:12 +0000
Message-ID: <152859.c1004063530@nixpkgs.nixlore.dev>
In-Reply-To: <152859@nixpkgs.nixlore.dev>
References: <152859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152859#issuecomment-1004063530
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can we identify the corruption and either fix or fail the build? Or, is there a bug in GHC? Let's explore these options instead of restarting successful builds.
