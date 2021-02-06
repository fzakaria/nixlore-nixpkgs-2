From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Sat, 06 Feb 2021 23:19:19 +0000
Message-ID: <112031.c774558413@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-774558413
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should probably be using `LIBVA_DRIVER_NAME=i965`.
