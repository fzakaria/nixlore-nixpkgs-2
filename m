From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecl: fails to build on MacOS
Date: Mon, 26 Oct 2020 12:03:00 +0000
Message-ID: <101615.c716503113@nixpkgs.nixlore.dev>
In-Reply-To: <101615@nixpkgs.nixlore.dev>
References: <101615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101615#issuecomment-716503113
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe someone could trace and see what are the file operations in question? Just to make sure `read`'s return what they should etc.
