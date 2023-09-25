From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Having Blender stable and LTS versions
Date: Mon, 25 Sep 2023 19:56:27 +0000
Message-ID: <256845.c1734375878@nixpkgs.nixlore.dev>
In-Reply-To: <256845@nixpkgs.nixlore.dev>
References: <256845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256845#issuecomment-1734375878
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to `--override-input nixpkgs nixpkgs/<version>` for version to match your system.
