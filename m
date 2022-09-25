From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspellDicts.en-computers and aspellDicts.en-science source urls no longer exist
Date: Sun, 25 Sep 2022 20:28:15 +0000
Message-ID: <192590.c1257272981@nixpkgs.nixlore.dev>
In-Reply-To: <192590@nixpkgs.nixlore.dev>
References: <192590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192590#issuecomment-1257272981
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Munksgaard

I have mirrored the contents over to the following two Gists:

https://gist.github.com/tjni/f5de9d2fc08dd1c6f5ba0269818b3b09
https://gist.github.com/tjni/47c9c1a567e76a7ee989afb70906f96a

The en-science Gists use the last `.dic` files from Wayback machine instead of the `.txt` files, because the file didn't look right when I realized the derivation locally.

I don't use `aspell` myself, so I'm not yet prepared to update these derivations, but please feel free to use those Gists as a source for a potential update.
