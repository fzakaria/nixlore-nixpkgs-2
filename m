From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.lsp: fix propagatedInputs
Date: Fri, 05 May 2023 10:10:33 +0000
Message-ID: <230070.r1414515421@nixpkgs.nixlore.dev>
In-Reply-To: <230070@nixpkgs.nixlore.dev>
References: <230070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230070#pullrequestreview-1414515421
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Could maybe have been cleaner with `lib.optionals` but I don't think that's important. LGTM

Reviewed-by: ulrikstrid <ulrikstrid@users.noreply.github.com>
