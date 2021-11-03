From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Wed, 03 Nov 2021 21:45:22 +0000
Message-ID: <144424.c960147862@nixpkgs.nixlore.dev>
In-Reply-To: <144424@nixpkgs.nixlore.dev>
References: <144424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144424#issuecomment-960147862
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I've accidentally pushed an old version of this commit, which uses an outdated release. It's now actually using the latest version, and also running unit tests :)

> One question though, would it be possible to add an update script? ASF updates rater often, and it does not have a maintainer. Upstream is very hostile towards people using outdated versions of asf.

That sounds like a good idea, I've included one :+1:
