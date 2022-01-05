From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntopng broken
Date: Wed, 05 Jan 2022 18:46:54 +0000
Message-ID: <151887.c1005987236@nixpkgs.nixlore.dev>
In-Reply-To: <151887@nixpkgs.nixlore.dev>
References: <151887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151887#issuecomment-1005987236
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's only supported via the nixos module. There's a (stale) [PR](https://github.com/NixOS/nixpkgs/pull/72862) to update it, but the current module might still work (although nixpkgs has an old ntopng).
