From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Sat, 10 Dec 2022 11:57:36 +0000
Message-ID: <187838.c1345248568@nixpkgs.nixlore.dev>
In-Reply-To: <187838@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838#issuecomment-1345248568
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want people to use `cargoPatches` for packages in nixpkgs, I really don't see how we'll be able to avoid people bypassing `cargoPatches` with this.
