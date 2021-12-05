From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build glibc on macOS
Date: Sun, 05 Dec 2021 15:50:12 +0000
Message-ID: <148724.c986253904@nixpkgs.nixlore.dev>
In-Reply-To: <148724@nixpkgs.nixlore.dev>
References: <148724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148724#issuecomment-986253904
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think glibc can build for darwin. But, if you want to cross-compile from darwin to linux, that should work.
