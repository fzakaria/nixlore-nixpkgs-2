From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{macaddr,ipaddr}: 5.2.0 -> 5.3.0
Date: Tue, 29 Mar 2022 06:08:03 +0000
Message-ID: <166134.r924070472@nixpkgs.nixlore.dev>
In-Reply-To: <166134@nixpkgs.nixlore.dev>
References: <166134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166134#pullrequestreview-924070472
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I took the liberty to add a cleaning patch to this PR (rename `minimumOCamlVersion` into `minimalOCamlVersion` and drop the redundant `useDune2 = true`).

Reviewed-by: vbgl <vbgl@users.noreply.github.com>
