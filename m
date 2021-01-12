From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image-aarch64-base: extracted from sd-image-aarch64
Date: Tue, 12 Jan 2021 14:33:17 +0000
Message-ID: <108880.c758695738@nixpkgs.nixlore.dev>
In-Reply-To: <108880@nixpkgs.nixlore.dev>
References: <108880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108880#issuecomment-758695738
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly speaking, all the RaspberryPi-related stuff doesn't belong into a "base image" either.

I think this should become more composable, but I'm not sure about the proper interface for this. @samueldr, any thoughts?
