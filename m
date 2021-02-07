From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Sun, 07 Feb 2021 12:46:11 +0000
Message-ID: <112031.c774668731@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-774668731
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, with correct `LIBVA_DRIVER_NAME=i965` the result is the same. It expected to libs have `_video.so` postfix.
