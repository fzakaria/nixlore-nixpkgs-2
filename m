From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make codegen-units configurable
Date: Thu, 03 Nov 2022 04:53:47 +0000
Message-ID: <132721.c1301638083@nixpkgs.nixlore.dev>
In-Reply-To: <132721@nixpkgs.nixlore.dev>
References: <132721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132721#issuecomment-1301638083
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as `codegenUnits` _can_ be set for each crate now. We've been using `8` for a while.
