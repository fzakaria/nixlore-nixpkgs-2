From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Murmur doesn't build without re2, doesn't depend on it
Date: Sun, 14 Mar 2021 13:51:08 +0000
Message-ID: <115745.c798911461@nixpkgs.nixlore.dev>
In-Reply-To: <115745@nixpkgs.nixlore.dev>
References: <115745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115745#issuecomment-798911461
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 14/03/2021 00:17, Moritz Hedtke wrote:
> I have no idea but what about:
> https://github.com/NixOS/nixpkgs/compare/master...mohe2015:mumble

This does it, and I assume is the properer fix. Now off to find out why
I thought Nix was magically supposed to figure these things out...
