From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llpp
Date: Sat, 14 Oct 2023 03:12:20 +0000
Message-ID: <260888.c1762541311@nixpkgs.nixlore.dev>
In-Reply-To: <260888@nixpkgs.nixlore.dev>
References: <260888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260888#issuecomment-1762541311
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ohh, thanks for looking at this! I build it with that version of mupdf and the aur patch, and it does build fine, but I get a runtime error now if run without arguments `Fatal error: exception Invalid_argument("index out of bounds")`.

Still, it does seem able to open pdfs now, so it's sort of usable :p
