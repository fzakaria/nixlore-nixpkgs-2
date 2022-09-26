From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move user-defined -idirafter to the end of args
Date: Mon, 26 Sep 2022 02:06:59 +0000
Message-ID: <191903.c1257380034@nixpkgs.nixlore.dev>
In-Reply-To: <191903@nixpkgs.nixlore.dev>
References: <191903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191903#issuecomment-1257380034
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can the same be achieved by reversing order of concatenated items in
https://github.com/NixOS/nixpkgs/blob/0446732359536566de33d8893bd4c682174e31e2/pkgs/build-support/cc-wrapper/add-flags.sh#L51
?
