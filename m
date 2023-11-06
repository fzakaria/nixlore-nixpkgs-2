From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Mon, 06 Nov 2023 23:37:50 +0000
Message-ID: <248972.c1797035820@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1797035820
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ImportError: /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib/libglib-2.0.so.0)
> ```

Nevermind that. I accidentally fucked around with LD_LIBRARY_PATH
