From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build pcre with jit sealloc
Date: Sat, 12 Nov 2022 09:08:54 +0000
Message-ID: <200815.c1312419692@nixpkgs.nixlore.dev>
In-Reply-To: <200815@nixpkgs.nixlore.dev>
References: <200815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200815#issuecomment-1312419692
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this change failed to build on darwin... so let's not change it for darwin.
