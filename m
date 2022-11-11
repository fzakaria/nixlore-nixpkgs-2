From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Fri, 11 Nov 2022 15:02:52 +0000
Message-ID: <199599.c1311796517@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1311796517
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @Mic92 @7c6f434c @xfix. I would like to know at least whether there are any fundamental objections, because I want to make similar changes for passing in capabilities that should be made "inheritable" (well, ambient, because inheritable apparently doesn't do what we want).
