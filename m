From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Thu, 02 Dec 2021 09:11:19 +0000
Message-ID: <140774.c984433348@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-984433348
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this issue in a Nix shell with `ghcid` and `ormolu`. I'll look into this a little more in the evening but at least to me it seems like this affects more than just a single package
