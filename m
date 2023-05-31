From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Wed, 31 May 2023 12:40:40 +0000
Message-ID: <234811.c1570161073@nixpkgs.nixlore.dev>
In-Reply-To: <234811@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#issuecomment-1570161073
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
```
(ntfy) Found pre-existing public StateDirectory= directory /var/lib/ntfy-sh, migrating to /var/lib/private/ntfy-sh.
(ntfy)[916]: Apparently, service previously had DynamicUser= turned off, and has now turned it on.
```
