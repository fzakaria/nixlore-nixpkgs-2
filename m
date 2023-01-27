From: "bhansconnect" <bhansconnect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Fri, 27 Jan 2023 16:44:39 +0000
Message-ID: <211120.c1406762164@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1406762164
X-GitHub-Login: bhansconnect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue on a raspberry pi 3B+ that is running raspbian 32bit. Probably not that useful of information, but I get all of the same results for https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1396847738

I also had left it running with the sandbox off overnight, but not sure if that actually fixed anything. Right now, the system is running super slow as it is trying to compile gcc. Maybe it is a workaround after a long wait for things to compile from source?
