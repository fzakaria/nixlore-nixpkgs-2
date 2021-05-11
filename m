From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm*Packages: fix output selection (lib.get*)
Date: Tue, 11 May 2021 15:49:27 +0000
Message-ID: <122554.c838721367@nixpkgs.nixlore.dev>
In-Reply-To: <122554@nixpkgs.nixlore.dev>
References: <122554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122554#issuecomment-838721367
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could, but so far our general convention is to choose the output with binaries as the default one; IIRC only glibc was an exception 😄
