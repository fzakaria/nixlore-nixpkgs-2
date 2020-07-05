From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.math-functions fails tests on darwin
Date: Sun, 05 Jul 2020 19:52:08 +0000
Message-ID: <92366.c653931411@nixpkgs.nixlore.dev>
In-Reply-To: <92366@nixpkgs.nixlore.dev>
References: <92366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92366#issuecomment-653931411
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the output is weird.  It's like... a tiny difference in float precision?  :thinking:  OK, filed upstream: https://github.com/bos/math-functions/issues/63
