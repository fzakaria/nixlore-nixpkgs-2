From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't discard string context from ContentAddressed derivations
Date: Wed, 01 Feb 2023 20:56:45 +0000
Message-ID: <214044.c1412709702@nixpkgs.nixlore.dev>
In-Reply-To: <214044@nixpkgs.nixlore.dev>
References: <214044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214044#issuecomment-1412709702
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh this is funny. I suppose one would need to do like an IFD to force the CA derivation to be built and get the store path.
