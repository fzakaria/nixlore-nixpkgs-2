From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: use system install & simplify wrapper
Date: Wed, 18 Oct 2023 10:30:45 +0000
Message-ID: <260871.c1768156106@nixpkgs.nixlore.dev>
In-Reply-To: <260871@nixpkgs.nixlore.dev>
References: <260871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260871#issuecomment-1768156106
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So becomes less XDG-Base-Directory-compliant? ☹️

I haven't found a way to change this directory, except via a build flag.
But since this is a binary distribution, I can't change that unfortunately.
