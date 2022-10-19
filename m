From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MythTV: 31.0 -> 32.0
Date: Wed, 19 Oct 2022 16:25:11 +0000
Message-ID: <190082.c1284274185@nixpkgs.nixlore.dev>
In-Reply-To: <190082@nixpkgs.nixlore.dev>
References: <190082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190082#issuecomment-1284274185
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the ```fix-qmake-var-syntax``` patch on top of @zero-one01 's  branch [here](https://github.com/acarrico/nixpkgs/tree/fix-190082). I haven't tried building it yet since my machine is already building my original version of the derivation in the background (due to NixOS upgrade), and it takes hours. That is actually what prompted me to notice this issue :).
