From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sonobuoy: Version has no 'v' prefix which leads to the search for a non-existent image
Date: Mon, 02 Nov 2020 06:19:21 +0000
Message-ID: <102432.c720262519@nixpkgs.nixlore.dev>
In-Reply-To: <102432@nixpkgs.nixlore.dev>
References: <102432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102432#issuecomment-720262519
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gah I messed that one up -- apologies and thanks for bringing this up!

No problem, this issue of passing the version via ldflags seems increasingly constant in golang packages related to kubernetes.

I would like to pass this dynamically, without having to hard code it in the package's `default.nix`.

BTW, Thanks for the quick response: D
