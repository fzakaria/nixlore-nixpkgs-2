From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 11 Feb 2021 16:08:10 +0000
Message-ID: <102547.c777606332@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-777606332
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to 0.3.21 from that PR fixed coredumps for me.
Also it fixed this issue:
> If set volume to 0% with alsamixer, it is impossible to revert the volume to normal with it, but amixer works:

Finally i have a working audio setup on linux, without that much pain, i can actually do stuff now, yay~
