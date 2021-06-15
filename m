From: "layday" <layday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Tue, 15 Jun 2021 12:02:13 +0000
Message-ID: <121903.c861439345@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-861439345
X-GitHub-Login: layday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've tried it on my x86 machine and it does indeed work without the entitlements.  Thank you for providing a workaround.  If it doesn't work on M1, then it might still be a good idea to keep this issue open.
