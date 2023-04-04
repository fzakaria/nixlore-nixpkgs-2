From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 11:01:12 +0000
Message-ID: <224366.c1495769560@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1495769560
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You using this module and finding this rust server better than `anki --syncserver` is a plenty good argument for me.

I, personally, would be happy to approve and see this PR merged once we have the release note indicating this change is happening, for whatever my opinion is worth.

And yeah, I think the community python version should probably be dropped since I don't really expect anyone to take the time to update it, especially since you could use this version instead of spending hours of time fighting with build-systems.
