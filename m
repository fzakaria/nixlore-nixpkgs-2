From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Thu, 08 Dec 2022 20:08:04 +0000
Message-ID: <203997.c1343294673@nixpkgs.nixlore.dev>
In-Reply-To: <203997@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#issuecomment-1343294673
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll fix the blesh issue, but don't understand why it happened since my script tries to eval (the attribute) after setting and aborts if it doesn't. Or at least that is the intention.
