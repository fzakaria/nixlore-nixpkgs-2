From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: default = {} for submodule not respected
Date: Wed, 10 Feb 2021 09:33:42 +0000
Message-ID: <112494.c776574323@nixpkgs.nixlore.dev>
In-Reply-To: <112494@nixpkgs.nixlore.dev>
References: <112494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112494#issuecomment-776574323
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly do you mean by "optional" option here? But I see that changing behavior is probably not practical.

Where would we put a note on the current behavior in the NixOS manual? I propose we [extend this paragraph or annotate the example](https://github.com/NixOS/nixpkgs/blob/c27692c75b4e431b9c3e84e4425ac966c62e9efa/nixos/doc/manual/development/option-types.xml#L508-L538).
