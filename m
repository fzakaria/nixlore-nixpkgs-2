From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ryujinx_1.1.733_=E2=86=92_1.1.747?=
Date: Thu, 04 May 2023 09:13:48 +0000
Message-ID: <229755.c1534367507@nixpkgs.nixlore.dev>
In-Reply-To: <229755@nixpkgs.nixlore.dev>
References: <229755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229755#issuecomment-1534367507
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating a package with an update script (if it's written correctly) should be as simple as: `nix-shell ./maintainers/scripts/update.nix --argstr package ryujinx`

Thanks for detailing the testProjectFile change, that's super helpful. I'm in the process of updating now.
