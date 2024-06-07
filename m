From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Fri, 07 Jun 2024 17:34:56 +0000
Message-ID: <201677.c2155253625@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-2155253625
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One potential thing that could be a good reason for why the update command might be used is downgrade protection which systemd-boot might have support for(?)
