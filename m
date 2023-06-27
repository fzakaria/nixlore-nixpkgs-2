From: "zze0s" <zze0s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: autobrr
Date: Tue, 27 Jun 2023 20:44:02 +0000
Message-ID: <224560.c1610185411@nixpkgs.nixlore.dev>
In-Reply-To: <224560@nixpkgs.nixlore.dev>
References: <224560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224560#issuecomment-1610185411
X-GitHub-Login: zze0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zze0s would it make sense to make a PR and add a lockfile to the Autobrr project itself? Is there any good reason for not adding it?

Hey, sorry for the delay, did not see this earlier.

We do have a lockfile for the web, [web/pnpm-lock.yaml](https://github.com/autobrr/autobrr/blob/develop/web/pnpm-lock.yaml).

Are you not able to use pnpm for the build?
