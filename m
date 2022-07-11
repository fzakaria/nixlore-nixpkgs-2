From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Mon, 11 Jul 2022 22:04:12 +0000
Message-ID: <178256.c1180914340@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1180914340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe libelf is buggy.  (We have 0.8.13 like [basically any distro](https://repology.org/project/libelf/versions).)  But yes, I understand that 32-bit platforms are not too interesting anymore.
