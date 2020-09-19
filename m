From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing stdlibc++.so.6
Date: Sat, 19 Sep 2020 04:07:53 +0000
Message-ID: <98233.c695160828@nixpkgs.nixlore.dev>
In-Reply-To: <98233@nixpkgs.nixlore.dev>
References: <98233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98233#issuecomment-695160828
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're referring to the extension from a random search, which should probably means it needs to be patched as a derivation.

Or you should use `haxelib` if possible from nixpkgs.
