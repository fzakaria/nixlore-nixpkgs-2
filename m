From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultGemConfig.mathematical: fix cross compilation
Date: Fri, 19 Jun 2020 09:58:08 +0000
Message-ID: <91077.c646548880@nixpkgs.nixlore.dev>
In-Reply-To: <91077@nixpkgs.nixlore.dev>
References: <91077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91077#issuecomment-646548880
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I have no idea about ruby packaging, but I had to add several libraries to buildinputs and add ruby to nativebuildinputs after I enabled strictdeps.
