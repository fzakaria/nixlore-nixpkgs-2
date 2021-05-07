From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dask-image ignore more flake8 failures
Date: Fri, 07 May 2021 20:34:32 +0000
Message-ID: <122101.c834757436@nixpkgs.nixlore.dev>
In-Reply-To: <122101@nixpkgs.nixlore.dev>
References: <122101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122101#issuecomment-834757436
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know a better solution to remove that flag without the `substituteInPlace` change I made? maybe a patch?

No, this is exactly what I would have done.
