From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: patch segfault on resolving .local addresses
Date: Thu, 10 Mar 2022 10:53:45 +0000
Message-ID: <163549.c1063922584@nixpkgs.nixlore.dev>
In-Reply-To: <163549@nixpkgs.nixlore.dev>
References: <163549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163549#issuecomment-1063922584
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to recompile chromium and firefox to try this out (apparently cups and thus gtk depends on avahi‽), so this should probably go to staging?
