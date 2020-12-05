From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabba: easy access to various JDK versions
Date: Sat, 05 Dec 2020 16:47:33 +0000
Message-ID: <105924.c739319668@nixpkgs.nixlore.dev>
In-Reply-To: <105924@nixpkgs.nixlore.dev>
References: <105924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105924#issuecomment-739319668
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=openjdk already achieves something pretty close to what you want here. Obviously we can't go back in time to add versions that were missed, but over time it should get better.  I don't think it makes sense to keep all these versions at the tip of nixpkgs forever.
