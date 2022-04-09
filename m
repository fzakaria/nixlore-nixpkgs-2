From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.libglvnd: fails to build. libtool func__fatal_error command not found
Date: Sat, 09 Apr 2022 14:00:35 +0000
Message-ID: <157665.c1094038221@nixpkgs.nixlore.dev>
In-Reply-To: <157665@nixpkgs.nixlore.dev>
References: <157665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157665#issuecomment-1094038221
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais That makes sense.

My goal is to to build CERN ROOT (`root`) statically. I'll try if it accepts OpenGL instead of libglvnd.
