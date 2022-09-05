From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfrankenstein: init at 0.9.1
Date: Mon, 05 Sep 2022 19:46:22 +0000
Message-ID: <177031.c1237419068@nixpkgs.nixlore.dev>
In-Reply-To: <177031@nixpkgs.nixlore.dev>
References: <177031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177031#issuecomment-1237419068
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not start for me :(
> 
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-177031-1]$ ./results/pdfrankenstein/bin/pdfrankenstein 
> pdfrankenstein: failed to initialize UI: failed to create loading pixbuf: Unrecognized image file format
> ```

That's actually a strange bug, when I open the tool through the desktop entry, works pretty well...
