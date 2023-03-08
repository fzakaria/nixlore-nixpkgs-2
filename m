From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose_1 - (python import) no module named 'compose'
Date: Wed, 08 Mar 2023 11:57:35 +0000
Message-ID: <216671.c1460048304@nixpkgs.nixlore.dev>
In-Reply-To: <216671@nixpkgs.nixlore.dev>
References: <216671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216671#issuecomment-1460048304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mixing python versions like this is not supported. Either use one of the many python2nix like tools or you need to construct that manually.
