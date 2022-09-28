From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: allow older openssl codecs
Date: Wed, 28 Sep 2022 21:15:42 +0000
Message-ID: <190950.c1261473229@nixpkgs.nixlore.dev>
In-Reply-To: <190950@nixpkgs.nixlore.dev>
References: <190950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190950#issuecomment-1261473229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should go to staging-next since this option _requires_ openssl 3.x, and would break the build on master.

like ``/nix/store/sg9v02dyy3301yq92k8kvdi17yfjrh52-nodejs-14.20.1/bin/node: --openssl-legacy-provider is not allowed in NODE_OPTIONS`` or is this a totally different issue?

I think that is a different issue unique to my environment. Sorry about the noise.
