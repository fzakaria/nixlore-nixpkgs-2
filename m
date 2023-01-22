From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `captive-browser` does not start
Date: Sun, 22 Jan 2023 13:25:31 +0000
Message-ID: <199200.c1399483912@nixpkgs.nixlore.dev>
In-Reply-To: <199200@nixpkgs.nixlore.dev>
References: <199200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199200#issuecomment-1399483912
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what would it take to add this patch as a proper PR?

pretty much just taking lourkeur's patch and sticking it into the dhcpcd derivation, a nice commit message, and a comment why the patch is there and when to get rid of it again. had tagged eelco as maintainer and then just forgot about the issue because it doesn't impacht our systems. :sweat:
