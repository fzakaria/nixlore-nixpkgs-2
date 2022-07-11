From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: unsupported locales detected
Date: Mon, 11 Jul 2022 21:12:22 +0000
Message-ID: <180935.c1180875177@nixpkgs.nixlore.dev>
In-Reply-To: <180935@nixpkgs.nixlore.dev>
References: <180935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180935#issuecomment-1180875177
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a fix for the installer to use the default locale format, that way any issues surrounding #179486 shouldn't be broken by more changes down the line. I'll make a PR soon once I finish some more testing
