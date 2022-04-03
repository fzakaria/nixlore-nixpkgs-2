From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Sun, 03 Apr 2022 07:07:15 +0000
Message-ID: <161570.c1086791470@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1086791470
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, do we have a plan hear?
> 
> 1. Make `checkInputs` and `nativeCheckInputs`
> 2. Sort python check input's, with the help of `nix-lint`
> 3. Finally do the OCaml cross stuff?

@Ericson2314 I have a PR for strictDeps in OCaml, what can I change in that to prepare for these changes?
