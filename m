From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovide: 0b976c3 -> 4159c47f
Date: Sun, 20 Jun 2021 19:57:30 +0000
Message-ID: <127506.c864604174@nixpkgs.nixlore.dev>
In-Reply-To: <127506@nixpkgs.nixlore.dev>
References: <127506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127506#issuecomment-864604174
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new version has one issues on my environment:
> 
> * The shift key only works for keys a-z. I can not type e.g. !@#?

I've also experienced this issue the last time I tried out the opengl branch, this makes neovide pretty unusable (to be fair, the vulkan version doesn't run at all here so it would strictly speaking still be an improvement for me).

Maybe we should wait for this PR to be merged first?
https://github.com/Kethku/neovide/pull/736
