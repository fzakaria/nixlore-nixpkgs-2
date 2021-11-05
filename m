From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: set "meta.platforms = platforms.unix"
Date: Fri, 05 Nov 2021 01:49:01 +0000
Message-ID: <144668.c961564712@nixpkgs.nixlore.dev>
In-Reply-To: <144668@nixpkgs.nixlore.dev>
References: <144668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144668#issuecomment-961564712
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should rename the PR to `perceptualdiff: support aarch64-linux`, that way ofborg can pick up the attrs to build automatically, see https://github.com/NixOS/ofborg for instructions.
