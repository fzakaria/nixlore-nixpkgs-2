From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nscd.service fails after suspend
Date: Thu, 02 Feb 2023 13:36:38 +0000
Message-ID: <148306.c1413758688@nixpkgs.nixlore.dev>
In-Reply-To: <148306@nixpkgs.nixlore.dev>
References: <148306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148306#issuecomment-1413758688
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs master switched to nsncd, which shouldn't have these issues anymore. Please reopen if this is still a problem with nsncd, or if you need to stick with glibc nscd for some reason.
