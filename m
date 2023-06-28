From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: stop special casing aarch platforms to comply with Hydra output limit
Date: Wed, 28 Jun 2023 17:43:55 +0000
Message-ID: <239548.c1611835181@nixpkgs.nixlore.dev>
In-Reply-To: <239548@nixpkgs.nixlore.dev>
References: <239548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239548#issuecomment-1611835181
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs oof that's a huge bummer. I know it probably doesn't help you much, but for what it's worth, the cross compilation story is getting a lot better thanks to the work on the wasm and javascript backends. Still probably a fair ways off though.

There's *also* some renewed effort to support PPC gathering steam, but that is also a bit dicey at the moment.

/offtopic
