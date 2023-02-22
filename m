From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Wed, 22 Feb 2023 05:27:02 +0000
Message-ID: <204005.c1439458917@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1439458917
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Philipp-M @mainrs sounds good, I'll open an issue to track this. I believe the current main issue is signups requiring a port open to work. Are there any other issues that would be combined in this? Perhaps @headblockhead, are you still having trouble with Unity 2022 and could this possibly be a NixOS and not unity bug?

Also just added `git` as a dependency, thanks Phillip-M! Seems good enough to be merged, gonna ping @SuperSandro2000 for re-review of the previous changes.
