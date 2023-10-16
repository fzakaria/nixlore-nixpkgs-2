From: "nicolaslt" <nicolaslt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nscd/nscnd socket access errors
Date: Mon, 16 Oct 2023 05:20:47 +0000
Message-ID: <259352.c1763743934@nixpkgs.nixlore.dev>
In-Reply-To: <259352@nixpkgs.nixlore.dev>
References: <259352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259352#issuecomment-1763743934
X-GitHub-Login: nicolaslt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally had the time to look at this again, I've manually created the symlink: it works now.

I have no idea why the symlink was missing still, and why it works with the symlink but doesn't without!

In any case, I'm going to close this issue. Thanks for your input @flokli
