From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 18:53:38 +0000
Message-ID: <127863.c867876255@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867876255
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A Nix file inside qmk_firmware upstream source tree? it would be great!

There's already a `shell.nix`! what's one more? :wink:

@bb2020 maybe this would make more sense as a convenient _builder_ as opposed to a package?

Even then, though, how do you envision the workflow? I think that might help find the best path forward.
