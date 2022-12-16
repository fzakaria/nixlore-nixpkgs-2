From: "nateberkopec" <nateberkopec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby-3.2.0-preview2 fails to build
Date: Fri, 16 Dec 2022 05:36:50 +0000
Message-ID: <190612.c1354247752@nixpkgs.nixlore.dev>
In-Reply-To: <190612@nixpkgs.nixlore.dev>
References: <190612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190612#issuecomment-1354247752
X-GitHub-Login: nateberkopec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get that same error on preview3. The fact that it works for you though means I might be doing something wrong or have something weird going on with my environment.

I'm just plugging the nix code above into `ruby.nix` and running `nix-build ruby.nix`, is there something I'm missing here? 

In any case I'll close because now I'm less sure this is a problem with the project.
