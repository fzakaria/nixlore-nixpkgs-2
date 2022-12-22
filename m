From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc,nixos/doc: minor cleanups
Date: Thu, 22 Dec 2022 00:04:12 +0000
Message-ID: <207150.c1362235333@nixpkgs.nixlore.dev>
In-Reply-To: <207150@nixpkgs.nixlore.dev>
References: <207150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207150#issuecomment-1362235333
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, why aren't we calling md-to-db automatically in the derivation?

People do not want NixOS systems to depend on pandoc/GHC.
