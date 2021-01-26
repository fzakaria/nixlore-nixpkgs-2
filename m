From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile aarch64 images on x86_64 with qemu aarch64 binfmt and flake master
Date: Tue, 26 Jan 2021 11:13:24 +0000
Message-ID: <110540.c767474602@nixpkgs.nixlore.dev>
In-Reply-To: <110540@nixpkgs.nixlore.dev>
References: <110540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110540#issuecomment-767474602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to write a NixOS test for this? Simply testing the build of a NixOS image for aarch64 from x86_64 seems impossible cause you would need network access.
