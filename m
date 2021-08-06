From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add smartcard support through opensc
Date: Fri, 06 Aug 2021 19:06:52 +0000
Message-ID: <132797.c894462061@nixpkgs.nixlore.dev>
In-Reply-To: <132797@nixpkgs.nixlore.dev>
References: <132797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132797#issuecomment-894462061
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'm new to nixpkgs, so I don't know whether this should be fixed here, but smart cards support also requires `services.pcscd.enable = true;`.
