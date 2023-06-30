From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.seqes: disable for OCaml < 4.14 & enable tests
Date: Fri, 30 Jun 2023 14:07:59 +0000
Message-ID: <240551.c1614707372@nixpkgs.nixlore.dev>
In-Reply-To: <240551@nixpkgs.nixlore.dev>
References: <240551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240551#issuecomment-1614707372
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build ocamlPackages.seqes ocamlPackages.seqes.passthru.tests
