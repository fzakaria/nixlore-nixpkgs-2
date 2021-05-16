From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Sun, 16 May 2021 14:23:43 +0000
Message-ID: <113903.c841824480@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-841824480
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does everyone think about turning oomd on by default? At least my system livelocks so badly (for dozens of minutes) without oomd that it is frankly unconscionable to be shipped to end users that way.
