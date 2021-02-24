From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-ethereum: Make multi output
Date: Wed, 24 Feb 2021 15:16:56 +0000
Message-ID: <113960.c785147688@nixpkgs.nixlore.dev>
In-Reply-To: <113960@nixpkgs.nixlore.dev>
References: <113960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113960#issuecomment-785147688
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@attila-lendvai The `clef` binary is still there, it's in `$out` just as before. If you want a separate output for `clef` just add it to the list :)

Just include it in that existing PR, that should be completely fine.
