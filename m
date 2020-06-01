From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klavaro: 3.08 -> 3.09
Date: Mon, 01 Jun 2020 16:57:15 +0000
Message-ID: <89061.c636985142@nixpkgs.nixlore.dev>
In-Reply-To: <89061@nixpkgs.nixlore.dev>
References: <89061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89061#issuecomment-636985142
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the linked Sourceforge page, the author mentions releasing 3.10. Would prefer to merge 3.10 vs 3.09. Looks like 3.10 is available on https://sourceforge.net/projects/klavaro/files/
Also, general best practice is to fetch a patch from the web vs including it in the Nix tree, though it looks like this patch will be redundant in v3.10.
