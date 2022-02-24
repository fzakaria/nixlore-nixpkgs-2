From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fscrypt-experimental: 0.3.1 -> 0.3.3
Date: Thu, 24 Feb 2022 22:01:05 +0000
Message-ID: <160747.c1050307276@nixpkgs.nixlore.dev>
In-Reply-To: <160747@nixpkgs.nixlore.dev>
References: <160747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160747#issuecomment-1050307276
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I'm not using fscrypt, just looking at what it is out of sheer curiosity.

This is the userland helper tool, I don't expect it to break things that easy contrary to the kernel part.
If it can runs, report its version, report the status of volumes and their encryption type or lack thereof, I guess it's safe to consider it working. :)

I'll craft the backport PR.
