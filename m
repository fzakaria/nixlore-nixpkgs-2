From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumblebee: fix build with GCC 10
Date: Tue, 06 Dec 2022 00:55:14 +0000
Message-ID: <204671.c1338504124@nixpkgs.nixlore.dev>
In-Reply-To: <204671@nixpkgs.nixlore.dev>
References: <204671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204671#issuecomment-1338504124
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is what I got trying to build this
```
error: hash mismatch in fixed-output derivation '/nix/store/x2yi2jib97lql3p77q64x126k5qcpp2b-f94a118a88cd76e2dbea33d735bd53cf54b486a1.patch.drv':
         specified: sha256-DbI7jAgr5BV6UYttWU9hfOArh2XbQvJcj9HXgrlDWGs=
            got:    sha256-3b5tLoMrGYSdg9Hz5bh0c44VIrbSZrY56JpWEyU/Pik=
```
