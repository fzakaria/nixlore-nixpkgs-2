From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 11:43:43 +0000
Message-ID: <251687.c1862608297@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1862608297
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd My suggestions are ready. Until you sync your fork of nixpkgs it's perhaps easier to see my contributions here:
https://github.com/NixOS/nixpkgs/compare/master...michaelshmitty:nixpkgs:martinetd-cryptpad
instead of here https://github.com/martinetd/nixpkgs/pull/1

The first commit "[Implement basic Nginx configuration for Cryptpad](https://github.com/NixOS/nixpkgs/commit/bf4b1394d227f0a898b10e16445b763337812517)" adds the simplified Nginix config. I've done some additional work that you are free to look at in following commits. Note that I wasn't able to test any of this. I still need to learn how I can quickly try this out on my own server without too much hassle. I can't run the tests on macOS. I'll need to setup a NixOS VM. Maybe I'll try that this afternoon.

Feel free to review my contributions at https://github.com/martinetd/nixpkgs/pull/1 before continuing the conversation here if you like. Thanks!
