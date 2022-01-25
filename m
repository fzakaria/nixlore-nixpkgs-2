From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fastapi: 0.71.0 -> 0.73.0
Date: Tue, 25 Jan 2022 18:27:57 +0000
Message-ID: <156390.r862701097@nixpkgs.nixlore.dev>
In-Reply-To: <156390@nixpkgs.nixlore.dev>
References: <156390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156390#pullrequestreview-862701097
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/156390

4 packages failed to build:
python310Packages.json-logging python310Packages.ormar python310Packages.slowapi python39Packages.ormar

9 packages built:
dyndnsc python310Packages.dependency-injector python310Packages.fastapi python39Packages.dependency-injector python39Packages.fastapi python39Packages.json-logging python39Packages.slowapi soco-cli theharvester
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
