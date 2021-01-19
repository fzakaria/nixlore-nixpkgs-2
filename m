From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Tue, 19 Jan 2021 18:40:03 +0000
Message-ID: <108938.c763042894@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-763042894
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Haskell infrastructure has switched to the new style with commit c78d10c8d3d57af385c0a3fd065403077756d715. It will land in `master` this Friday. I have also updated the generator code and released new versions to Hackage, so I guess the Haskell infrastructure can be considered *done*.
