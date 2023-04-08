From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: point rustc to the correct linker
Date: Sat, 08 Apr 2023 22:24:56 +0000
Message-ID: <220429.c1500989132@nixpkgs.nixlore.dev>
In-Reply-To: <220429@nixpkgs.nixlore.dev>
References: <220429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220429#issuecomment-1500989132
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs I thought there was something along these lines already?

Do you mean https://github.com/NixOS/nixpkgs/pull/221413 ?

That is for `buildRustPackage`; this is for `buildRustCrate`.
