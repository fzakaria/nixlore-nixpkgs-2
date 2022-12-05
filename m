From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigbee2mqtt: convert to buildNpmPackage and adopt; 1.28.0 -> 1.28.4; update syscall filter
Date: Mon, 05 Dec 2022 19:02:24 +0000
Message-ID: <204331.c1337978912@nixpkgs.nixlore.dev>
In-Reply-To: <204331@nixpkgs.nixlore.dev>
References: <204331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204331#issuecomment-1337978912
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not know about `buildNpmPackage` yet 🤔
Nice to see, we no longer need to maintain a copy of the lock file  😀
Works fine on my pi 4 using 22.11.
