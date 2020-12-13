From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross: binary names of binutils passed to nativeBuildInputs are prefixed with "armv7l-unknown-linux-gnueabihf-"
Date: Sun, 13 Dec 2020 05:24:55 +0000
Message-ID: <106766.c743953837@nixpkgs.nixlore.dev>
In-Reply-To: <106766@nixpkgs.nixlore.dev>
References: <106766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106766#issuecomment-743953837
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how would you go about fixing the mesa build trying to access `nm` and failing because it can't?
