From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bee and bee-clef systemd units contain unpatched paths
Date: Sat, 20 Feb 2021 16:01:30 +0000
Message-ID: <113697.c782705526@nixpkgs.nixlore.dev>
In-Reply-To: <113697@nixpkgs.nixlore.dev>
References: <113697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113697#issuecomment-782705526
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should not install the `.service` files in the `bee-clef` derivation as it has limited usefulness anyways (as we have a proper module for it).

I thought the module was using the `.service` file from the package....
