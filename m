From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: xemu
Date: Wed, 15 Feb 2023 14:38:39 +0000
Message-ID: <214348.c1431472919@nixpkgs.nixlore.dev>
In-Reply-To: <214348@nixpkgs.nixlore.dev>
References: <214348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214348#issuecomment-1431472919
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

never mind, it seems link time optimization broke it. Does `nix run github:genericnerdyusername/nixpkgs/xemu-init#xemu` work for you? (the compile will take a couple of minutes)
