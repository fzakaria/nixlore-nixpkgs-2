From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: fix build on darwin
Date: Sat, 15 Oct 2022 17:35:44 +0000
Message-ID: <195707.c1279789814@nixpkgs.nixlore.dev>
In-Reply-To: <195707@nixpkgs.nixlore.dev>
References: <195707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195707#issuecomment-1279789814
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle The occurrence of `gcc` in `lib/engine-dylib/src/engine.rs` is now replaced. Thanks!
