From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheels in separate derivation
Date: Thu, 28 Apr 2022 14:31:25 +0000
Message-ID: <170577.c1112281257@nixpkgs.nixlore.dev>
In-Reply-To: <170577@nixpkgs.nixlore.dev>
References: <170577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170577#issuecomment-1112281257
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it the intention to make all python builds follow the "anything-to-wheel, wheel to /nix/store" path?
What about `format = "other"`?
