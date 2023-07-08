From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: link libc++abi on Darwin
Date: Sat, 08 Jul 2023 13:35:40 +0000
Message-ID: <242283.c1627286307@nixpkgs.nixlore.dev>
In-Reply-To: <242283@nixpkgs.nixlore.dev>
References: <242283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242283#issuecomment-1627286307
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve built this with a clang 16 stdenv, but there’s no reason it shouldn’t work with a clang 11 one.
