From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine{Unstable,Staging}: 5.20 -> 5.21 / wineStable: 5.0.2 -> 5.0.3 / airwave: mark as broken
Date: Sun, 22 Nov 2020 11:45:09 +0000
Message-ID: <103233.c731735218@nixpkgs.nixlore.dev>
In-Reply-To: <103233@nixpkgs.nixlore.dev>
References: <103233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103233#issuecomment-731735218
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ It seems like that file [changed a lot](https://source.winehq.org/git/wine.git/blobdiff/5b62f89baa82daecd430897de0bb5cab32c5fc5e..bedfb9cae224a369efa4588332a5518dbee57035:/dlls/crypt32/rootstore.c) since the 5.21.
