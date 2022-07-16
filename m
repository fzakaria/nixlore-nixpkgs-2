From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Sat, 16 Jul 2022 16:57:00 +0000
Message-ID: <137127.c1186239158@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1186239158
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari If we could accelerate the RTS configure stuff just a little bit, we could use neither Hadrian nor Make and keep all the easy functionality @sternenseemann is mentioning.
