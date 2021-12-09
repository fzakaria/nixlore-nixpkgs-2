From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Thu, 09 Dec 2021 15:04:10 +0000
Message-ID: <147107.c989935474@nixpkgs.nixlore.dev>
In-Reply-To: <147107@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#issuecomment-989935474
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled Fluffychat Version 1.1.0.
it does work nicely. But encryption support is missing in 1.1.0 and 0.41.2, even though `olm` is in `buildInputs`, so not sure what the reason is there.
