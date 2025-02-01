From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Sat, 01 Feb 2025 19:51:01 +0000
Message-ID: <163024.c2629088130@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-2629088130
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tecosaur I took a quick look, looks promising!
1. I don't really understand what you're intending to do with `snapshots`? (AFAIK `kopia`'s `snapshot` is simply its terminology for a "backup set", and is completely unrelated to filesystem snapshots)
2. Are the occurences of `authelia` in above code a copy-paste mistake?
