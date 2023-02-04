From: "joelkoen" <joelkoen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rich-cli: --pager does not work
Date: Sat, 04 Feb 2023 00:45:54 +0000
Message-ID: <211987.c1416564391@nixpkgs.nixlore.dev>
In-Reply-To: <211987@nixpkgs.nixlore.dev>
References: <211987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211987#issuecomment-1416564391
X-GitHub-Login: joelkoen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more troubleshooting and the only thing I can find that doesn't seem to work is `--pager`. If another issue comes up I'll mark it as broken, but I don't think this breaks the whole package as piping into another pager works fine.
