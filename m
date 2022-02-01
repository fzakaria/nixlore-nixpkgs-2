From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.http2 not building on aarch64-darwin
Date: Tue, 01 Feb 2022 11:20:09 +0000
Message-ID: <157619.c1026736698@nixpkgs.nixlore.dev>
In-Reply-To: <157619@nixpkgs.nixlore.dev>
References: <157619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157619#issuecomment-1026736698
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://github.com/kazu-yamamoto/http2/blob/v3.0.2/Network/HTTP2/Arch/Status.hs#L44>, seems like this will fix itself with 3.0.3.
