From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen does not build on EFI systems, deprecated checks being performed
Date: Thu, 02 Nov 2023 01:49:36 +0000
Message-ID: <127404.c1789935161@nixpkgs.nixlore.dev>
In-Reply-To: <127404@nixpkgs.nixlore.dev>
References: <127404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127404#issuecomment-1789935161
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@permezel i looked into this couple of months ago and it looked to me like it just didnt work because of assertions left over before xen supported efi but im not knowledgeable enough on the subject to confirm if that is the only thing needed to fix
