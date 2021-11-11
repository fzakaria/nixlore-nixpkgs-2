From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl_x_x: fix tarball urls
Date: Thu, 11 Nov 2021 00:01:05 +0000
Message-ID: <144642.c965857269@nixpkgs.nixlore.dev>
In-Reply-To: <144642@nixpkgs.nixlore.dev>
References: <144642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144642#issuecomment-965857269
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After parameterizing the version, all of the `isl` packages want to be rebuilt. 

All isl packages succeeded being built locally. (I will therefore remove the draft status)

Also, `nixpkgs-review` seems to want to rebuilt an insane amount of packages.
The amount of package rebuilds is just way to much for me to run.
