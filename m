From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matrix-dendrite should make use of sandboxing
Date: Tue, 04 May 2021 15:49:11 +0000
Message-ID: <121608.c832046848@nixpkgs.nixlore.dev>
In-Reply-To: <121608@nixpkgs.nixlore.dev>
References: <121608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121608#issuecomment-832046848
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for systemd's sandboxing options can be found on https://www.freedesktop.org/software/systemd/man/systemd.exec.html and https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html. Reading that should provide you with everything needed to use them.
