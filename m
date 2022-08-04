From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: pin webassemblyjs to 1.11.1
Date: Thu, 04 Aug 2022 07:21:19 +0000
Message-ID: <185101.c1204866072@nixpkgs.nixlore.dev>
In-Reply-To: <185101@nixpkgs.nixlore.dev>
References: <185101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185101#issuecomment-1204866072
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just going to test a random set of packages...

@ofborg build nodePackages.flood webassemblyjs-cli
@ofborg test thelounge
