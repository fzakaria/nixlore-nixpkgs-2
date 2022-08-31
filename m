From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: ignore openssl 3 deprecation warnings
Date: Wed, 31 Aug 2022 15:56:06 +0000
Message-ID: <189126.c1233124576@nixpkgs.nixlore.dev>
In-Reply-To: <189126@nixpkgs.nixlore.dev>
References: <189126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189126#issuecomment-1233124576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, why not.  I expect it would be possible to be more specific with `-Wno-error=deprecated-declarations` (untested so far).
