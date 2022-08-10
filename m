From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Wed, 10 Aug 2022 22:16:39 +0000
Message-ID: <185824.c1211339755@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1211339755
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Did you successfully build this, as indicated in the PR template, or did you just tick that since you're running on `x86_64-linux`?

No; I ran it again and it failed. 

I looked at this as 15.5.2 were failing to me. I ended moving to `-bin`.

> 2. Did you run the `node-packages` regeneration script? I ask since there are some formatting changes in there which makes me suspect that you might've edited this manually instead of running the script.

I did by hand. Want me to rerun it?
