From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 515.86.01 -> 525.60.11
Date: Tue, 13 Dec 2022 00:40:36 +0000
Message-ID: <203522.c1347582138@nixpkgs.nixlore.dev>
In-Reply-To: <203522@nixpkgs.nixlore.dev>
References: <203522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203522#issuecomment-1347582138
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Portal with RTX was released today, and requires 525.60. Should this be backported?

I believe you can use the nvidiaPackages.production option in this case?
