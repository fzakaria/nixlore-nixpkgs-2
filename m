From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxychains: add package option
Date: Thu, 09 Nov 2023 15:55:05 +0000
Message-ID: <222667.c1804096580@nixpkgs.nixlore.dev>
In-Reply-To: <222667@nixpkgs.nixlore.dev>
References: <222667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222667#issuecomment-1804096580
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about add a symlink `ln -s proxychains4 proxychains`? Archlinux do this thing, <https://archlinux.org/packages/extra/x86_64/proxychains-ng/> Why not nixos do it, too?
