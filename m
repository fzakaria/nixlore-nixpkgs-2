From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] Unbreak conan (upgrade pyjwt, conan)
Date: Sat, 09 Jul 2022 11:08:43 +0000
Message-ID: <178579.c1179525308@nixpkgs.nixlore.dev>
In-Reply-To: <178579@nixpkgs.nixlore.dev>
References: <178579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178579#issuecomment-1179525308
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pyjwt update [isn't liked by homeassistant](https://hydra.nixos.org/build/183293075).  There might be more, though all hopefully trivial to resolve.  /cc e.g. @mweinelt I guess and /cc PR #180752
