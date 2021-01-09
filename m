From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobuoy: 0.19.0 -> 0.20.0
Date: Sat, 09 Jan 2021 22:22:23 +0000
Message-ID: <106928.c757376302@nixpkgs.nixlore.dev>
In-Reply-To: <106928@nixpkgs.nixlore.dev>
References: <106928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106928#issuecomment-757376302
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build sonobuoy

LGTM, thank you! I've just added to the PR a few comments to make reviewing the next upgrade easier, as I had been surprised by why there was a need for `rev` despite the `version` field being present :)
