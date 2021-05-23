From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: Fix redirects not working for subprocesses
Date: Sun, 23 May 2021 15:00:40 +0000
Message-ID: <124157.c846576738@nixpkgs.nixlore.dev>
In-Reply-To: <124157@nixpkgs.nixlore.dev>
References: <124157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124157#issuecomment-846576738
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> 
>     * [gns3-server](https://gist.github.com/83ce4107fc421851b9ae791d74679830)

Looks unrelated:

```
ERROR: Could not find a version that satisfies the requirement py-cpuinfo==7.0.0 (from gns3-server)
```
