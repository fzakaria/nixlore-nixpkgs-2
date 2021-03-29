From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Mon, 29 Mar 2021 14:19:43 +0000
Message-ID: <97861.c809417970@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-809417970
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have the same problem of gpg-agent duplication, problem of homedir. This happen at initrd stage but this is probably linked : https://github.com/NixOS/nixpkgs/issues/106563#issuecomment-742652587  :/ 
Seems gpg is sort of personnal nightmare...
