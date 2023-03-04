From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi does not build
Date: Sat, 04 Mar 2023 22:47:37 +0000
Message-ID: <219578.c1454911614@nixpkgs.nixlore.dev>
In-Reply-To: <219578@nixpkgs.nixlore.dev>
References: <219578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219578#issuecomment-1454911614
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Totally agree! Ill see if the maintainer is cool with changing that up.

Yeah, that should add it. From what I've seen in the past though, NDI releases the SDK with just `v5` but dont actually provide the full version. So when they update it the url never changes 😞  so even if you are downloading the right file it might be a newer version than the hash that is being checked
