From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd stage 1: Unhide docs and round out assertions about unsupported features.
Date: Sat, 22 Apr 2023 11:47:14 +0000
Message-ID: <226237.c1518623700@nixpkgs.nixlore.dev>
In-Reply-To: <226237@nixpkgs.nixlore.dev>
References: <226237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226237#issuecomment-1518623700
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR added some assertions, because systemd in initrd actually ignores some of these keys.

What are these keys set to in your case?
