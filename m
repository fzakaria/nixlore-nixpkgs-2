From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCrystalPackage doesn't link amber properly
Date: Tue, 16 Aug 2022 13:14:46 +0000
Message-ID: <185740.c1216623130@nixpkgs.nixlore.dev>
In-Reply-To: <185740@nixpkgs.nixlore.dev>
References: <185740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185740#issuecomment-1216623130
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only tried on unstable *and* with the crystal flake at https://github.com/manveru/crystal-flake in order to get the most recent crystal. My guess it's an issue with our older crystal in nixpkgs (I *really* need to fix that...). Any chance you can try it out with that flake?
