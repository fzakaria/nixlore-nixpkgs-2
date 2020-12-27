From: "expelledboy" <expelledboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Sun, 27 Dec 2020 19:04:03 +0000
Message-ID: <107747.c751504371@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-751504371
X-GitHub-Login: expelledboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what libBLAS is, but I grok'd and found a package which includes [Darwin package install for Accelerate Framework Library](https://github.com/khssnv/nixpkgs/blob/c1e60d958402a7750193c803e5e52fc0d7017b05/pkgs/applications/gis/gmt/default.nix), might be useful?
