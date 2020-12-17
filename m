From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Thu, 17 Dec 2020 10:38:34 +0000
Message-ID: <107017.c747358087@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-747358087
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My hash is different from yours, do you have any other changes applied?

@SFrijters does not have the output hash in their fragment (unless I missed it ;)), only the derivation hash. For me, the derivation hash is also `/nix/store/wzh1zdzv3lwrj1j6hscjr5j89xl58if9-amdvlk-2020.Q4.6.drv`, so at the very least, we are building the same thing.
