From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Wed, 10 Mar 2021 05:19:03 +0000
Message-ID: <115270.c794898270@nixpkgs.nixlore.dev>
In-Reply-To: <115270@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#issuecomment-794898270
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the snd round @SuperSandro2000 ! How this MR looks now?

While implementing the changes, I started to wonder if there is a tool available to check the style. And possibly some of the facts like the one that using qmake means enabling parallel building. E.g. something like `hlint` that is used in Haskell. (I'll probably start a thread at nixos discourse as if there are tools, I think other people would benefit knowing about those - I tried to search for some but didn't find anything yet.)

Late addition:

It turned out that there are several suitable tools. I'll start trying them out.
