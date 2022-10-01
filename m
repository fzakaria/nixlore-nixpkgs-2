From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-index: 1.3.3 -> 1.3.4
Date: Sat, 01 Oct 2022 12:13:35 +0000
Message-ID: <193898.c1264347577@nixpkgs.nixlore.dev>
In-Reply-To: <193898@nixpkgs.nixlore.dev>
References: <193898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193898#issuecomment-1264347577
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove the legacy `useDune2` attribute and set `minimalOCamlVersion` to "4.08" at least. Thanks.
