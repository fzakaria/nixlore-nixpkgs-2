From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: fix reboots after 56d7e7492cbf2d61bd570f5b0a8015040e80aae9
Date: Wed, 13 Jan 2021 19:16:03 +0000
Message-ID: <108881.c759660814@nixpkgs.nixlore.dev>
In-Reply-To: <108881@nixpkgs.nixlore.dev>
References: <108881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108881#issuecomment-759660814
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those separate `Options` lines look wrong. Are we sure this should be a list?
