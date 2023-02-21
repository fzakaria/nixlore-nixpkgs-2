From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Tue, 21 Feb 2023 13:20:54 +0000
Message-ID: <216577.c1438481770@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1438481770
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This even happens on Debian Sid with the GCC12 and OpenCL from the Debian repos. Thus, I would agree, this is probably an upstream bug. I am not sure whether this is a GCC bug or a OpenMM bug ... At least it also still happens on OpenMM's master branch.
