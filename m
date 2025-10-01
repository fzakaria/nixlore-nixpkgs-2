From: "Doridian" <Doridian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make vendorSha256 or vendorHash optional in buildGoModule
Date: Wed, 01 Oct 2025 18:59:26 +0000
Message-ID: <186910.c3357724709@nixpkgs.nixlore.dev>
In-Reply-To: <186910@nixpkgs.nixlore.dev>
References: <186910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186910#issuecomment-3357724709
X-GitHub-Login: Doridian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this maybe be reopened, given there is a real discrepancy between how you can use the lockfiles of other languages, but not Golang?
Like, npm and uv as two examples I've worked with that don't require manually adding or precomputing a hash

I would consider myself fairly new to Nix, so maybe at some point once I've learnt the ropes a lot more so to speak, I might be able to look at this myself, but I'm not quite to a level where I could dig this deep just yet.
