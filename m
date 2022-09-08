From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_5_4.wireguard: fix cross build
Date: Thu, 08 Sep 2022 09:23:50 +0000
Message-ID: <189599.c1240458389@nixpkgs.nixlore.dev>
In-Reply-To: <189599@nixpkgs.nixlore.dev>
References: <189599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189599#issuecomment-1240458389
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the wireguard pkg needs an update because some changes got backported into 4.14 and 4.9, which is why it fails to build here
