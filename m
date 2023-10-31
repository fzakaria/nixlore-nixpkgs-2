From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: fetch source code from GitHub
Date: Tue, 31 Oct 2023 16:19:19 +0000
Message-ID: <255970.c1787550626@nixpkgs.nixlore.dev>
In-Reply-To: <255970@nixpkgs.nixlore.dev>
References: <255970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255970#issuecomment-1787550626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Official Git repo is on GitHub but the download page still promotes osgeo: https://libgeos.org/usage/download/

I am not aware of any specific policy but generally, it is a good idea to follow the upstream instructions as closely as possible when building the package to minimize divergences. In the end, it is up to the individual maintainers.
