From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] igraph: 0.9.4 -> 0.9.5
Date: Fri, 12 Nov 2021 07:16:42 +0000
Message-ID: <145592.c966878611@nixpkgs.nixlore.dev>
In-Reply-To: <145592@nixpkgs.nixlore.dev>
References: <145592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145592#issuecomment-966878611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `python3Packages.cozy` (which I'm not fixing cause it's not https://pypi.org/project/Cozy/ and shouldn't be in `pythonPackages` anyway).
cc @MostAwesomeDude
