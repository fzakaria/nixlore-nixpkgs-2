From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshcentral: 1.1.6 -> 1.1.19
Date: Mon, 08 Jan 2024 11:55:36 +0000
Message-ID: <227042.c1880860465@nixpkgs.nixlore.dev>
In-Reply-To: <227042@nixpkgs.nixlore.dev>
References: <227042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227042#issuecomment-1880860465
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/Ylianst/MeshCentral/pull/5619#issuecomment-1880846650,

> meshcentral installs packages on the fly if they are missing.

I suggest we drop the package because it is incompatible with Nix.
