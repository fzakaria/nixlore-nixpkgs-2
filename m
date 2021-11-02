From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: add support for command line arguments
Date: Tue, 02 Nov 2021 07:05:15 +0000
Message-ID: <136591.c957151673@nixpkgs.nixlore.dev>
In-Reply-To: <136591@nixpkgs.nixlore.dev>
References: <136591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136591#issuecomment-957151673
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haizaar LGTM, I've successfully tested the patch on my machine. In fact, I have a similar solution to pass commandline args to brave (a wrapper for the wrapper, so I don't have to touch nixpkgs), but polykernel's approach is much cleaner of course. I don't have permission to merge this though, but you've got my thumbs up ;)
