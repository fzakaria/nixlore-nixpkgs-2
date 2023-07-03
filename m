From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Mon, 03 Jul 2023 18:54:27 +0000
Message-ID: <241313.c1619008124@nixpkgs.nixlore.dev>
In-Reply-To: <241313@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#issuecomment-1619008124
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think ofborg understand this commit syntax. Can you split in two commit or use pkg1,pkg2: init at v1,v2 (ofborg understand this).

i will test molecule soon. Can we test molecules plugin without molecules ? I know how to test molecule plugin but wanted to test them separately.

Why are you reversing the deps ?
