From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: build builtins on darwin
Date: Tue, 16 Aug 2022 07:37:41 +0000
Message-ID: <186575.c1216260926@nixpkgs.nixlore.dev>
In-Reply-To: <186575@nixpkgs.nixlore.dev>
References: <186575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186575#issuecomment-1216260926
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should be good to go to staging ; make sure to follow status of staging since sometimes these kind of stdenv changes can cause unforeseen consequences

Thanks for bringing this up, I was wondering where I can follow this? It doesn't look like Hydra builds staging anymore, so is the idea to keep an eye out for the next round of stabilization on staging-next?
