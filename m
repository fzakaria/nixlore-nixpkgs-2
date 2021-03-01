From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: console.earlySetup does not build
Date: Mon, 01 Mar 2021 22:36:19 +0000
Message-ID: <114698.c788354549@nixpkgs.nixlore.dev>
In-Reply-To: <114698@nixpkgs.nixlore.dev>
References: <114698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114698#issuecomment-788354549
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is doing `console.font = "ter-v32b";` undesirable in your use case? I think that's the expected way to set `console.font`.

That would have been far too easy compared to diving into nixpkgs, figuring out which line causes it and rewriting that following by opening a PR...

I guessed I couldn't find the wood due to all the trees. Thanks :)
