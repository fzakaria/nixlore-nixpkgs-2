From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 18 Oct 2022 18:14:07 +0000
Message-ID: <194310.c1282816848@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1282816848
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased to fix merge conflict. There were no other changes in that last push

I still haven't had time to look at the complexity of dealing with rearchitecting the build system to avoid building a few (patched) deps internally instead of using system libs, but hopefully will get to that at some point
