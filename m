From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider building GHC with Haskell libraries linked in statically
Date: Mon, 05 Jul 2021 17:08:57 +0000
Message-ID: <129245.c874242842@nixpkgs.nixlore.dev>
In-Reply-To: <129245@nixpkgs.nixlore.dev>
References: <129245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129245#issuecomment-874242842
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really understand why linking e.g. `libHSfilepath-*` statically into the ghc binary affects TemplateHaskell at all. If anybody could find a resource that we could link to from the GHC nix derivations, we could close this ticket as something we don't want to do.

@mpickering / @adamse / @bgamari If you have time, could you help us out with a good explanation or upstream GHC ticket to link to?
