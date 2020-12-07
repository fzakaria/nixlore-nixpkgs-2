From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: 0.13.1 -> 0.14.0
Date: Mon, 07 Dec 2020 11:18:30 +0000
Message-ID: <105669.c739853851@nixpkgs.nixlore.dev>
In-Reply-To: <105669@nixpkgs.nixlore.dev>
References: <105669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105669#issuecomment-739853851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to look good:
> 
> > @ofborg bazel-watcher on aarch64-linux — Success
> > @ofborg bazel-watcher on x86_64-linux — Success
> > @ofborg bazel-watcher, bazel-watcher.passthru.tests on aarch64-linux — Success
> > @ofborg bazel-watcher, bazel-watcher.passthru.tests on x86_64-linux — Success
> 
> No builds seem to be pending for darwin? Is this right?

yeah, darwin was not build. Not sure why. Please mark it broken on darwin then it can be merged.
