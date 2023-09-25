From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The FDK AAC codec is under an incorrect license
Date: Mon, 25 Sep 2023 20:22:17 +0000
Message-ID: <257324.c1734408934@nixpkgs.nixlore.dev>
In-Reply-To: <257324@nixpkgs.nixlore.dev>
References: <257324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257324#issuecomment-1734408934
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://fedoraproject.org/wiki/Licensing/FDK-AAC and https://en.wikipedia.org/wiki/Fraunhofer_FDK_AAC say it's a custom free license.

Should be a matter of adding an entry in https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix and referring in the file.

Do you want to give it a go?
