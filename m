From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Allow the linker to be chosen independently
Date: Fri, 14 May 2021 21:47:54 +0000
Message-ID: <122778.c841519716@nixpkgs.nixlore.dev>
In-Reply-To: <122778@nixpkgs.nixlore.dev>
References: <122778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122778#issuecomment-841519716
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Yeah I don't really like the name either, but I don't intend for it to be really stable so we can just change it later. I somewhat hope as the bootstrapping logic becomes more standardized across all the combinations, we can move it out of the default.nix anyways.
