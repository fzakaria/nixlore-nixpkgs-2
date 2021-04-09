From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 09 Apr 2021 17:44:28 +0000
Message-ID: <118661.c816848147@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816848147
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any comment on this? :) Because this may be relevant for the policy itself :)

I imagine the new workflow to be applying that label opens up a new PR for a stable release. So then CI can kick in immediately and reviewing can be done.

Does that make sense? There was no question so I'm not sure this conflicts with my suggestion (now that I've clarified that I'm for PRs also for backports, just need to find good automation).
