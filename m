From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.12.33 -> 1.12.37
Date: Wed, 21 Dec 2022 05:07:36 +0000
Message-ID: <201838.r1225466923@nixpkgs.nixlore.dev>
In-Reply-To: <201838@nixpkgs.nixlore.dev>
References: <201838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201838#pullrequestreview-1225466923
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

checks out

```
[nix-shell:~/.cache/nixpkgs-review/pr-201838]$ glooctl version;glooctl check 
Client: {"version":"1.12.37"}
Checking deployments... OK
Checking pods... OK
Checking upstreams...
....
```

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
