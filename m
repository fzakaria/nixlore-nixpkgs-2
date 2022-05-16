From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing multiple Eclipse packages leads to collisions and only one XDG desktop item available for app launchers that support XDG desktop items
Date: Mon, 16 May 2022 16:31:34 +0000
Message-ID: <173162.c1127886796@nixpkgs.nixlore.dev>
In-Reply-To: <173162@nixpkgs.nixlore.dev>
References: <173162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173162#issuecomment-1127886796
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see how this could be annoying, but this isn't a use case for me, so I probably won't spend time on a fix.

In theory one could even install multiple versions of `eclipse-platform` with different sets of plugins -- not sure how those could be disambiguated either.
