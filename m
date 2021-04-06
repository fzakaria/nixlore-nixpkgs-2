From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Tue, 06 Apr 2021 21:09:10 +0000
Message-ID: <118461.c814441749@nixpkgs.nixlore.dev>
In-Reply-To: <118461@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#issuecomment-814441749
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I was too curious ;-) First of all, the changes work well for me. 

My main question would be: Did you intend to also change the build of the non-`darwin` version of `rmlint` or is it just a leftover of a first PoC @stephank?
(I tested around a bit but have no proper test environment for `linux` currently, therefore I always prefer to not change non-`darwin` versions...)
