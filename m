From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.14.4 -> 0.15.0
Date: Sun, 25 Oct 2020 12:53:20 +0000
Message-ID: <101326.c716143451@nixpkgs.nixlore.dev>
In-Reply-To: <101326@nixpkgs.nixlore.dev>
References: <101326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101326#issuecomment-716143451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My tip is that some property of the machine/builder is triggering this, as it was pretty well reproducible on Hydra but always scheduled on the "hash-named" boxes which are probably very uniform.
