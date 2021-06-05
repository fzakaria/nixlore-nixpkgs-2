From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.tz is incompatible with new tzdata format
Date: Sat, 05 Jun 2021 12:29:46 +0000
Message-ID: <102937.c855233478@nixpkgs.nixlore.dev>
In-Reply-To: <102937@nixpkgs.nixlore.dev>
References: <102937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102937#issuecomment-855233478
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/102946 has solved the practical problem for NixOS users and other distros seem to take the same approach. I don't see a reason to switch to the slim format again. It'd be nice for upstream to implement this, but it's not relevant for nixpkgs anymore.
