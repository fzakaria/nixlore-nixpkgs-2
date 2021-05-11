From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm*Packages: fix output selection (lib.get*)
Date: Tue, 11 May 2021 09:08:49 +0000
Message-ID: <122554.c838122999@nixpkgs.nixlore.dev>
In-Reply-To: <122554@nixpkgs.nixlore.dev>
References: <122554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122554#issuecomment-838122999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps my mind is flakey.  It might also have purpose in `buildInputs` (.dev by default unless you select something explicitly) and elsewhere.  All the more reason not to change it hastily.
