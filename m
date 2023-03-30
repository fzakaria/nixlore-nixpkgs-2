From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cve-bin-tool: 3.1.2 -> 3.2
Date: Thu, 30 Mar 2023 09:16:43 +0000
Message-ID: <210230.c1489970174@nixpkgs.nixlore.dev>
In-Reply-To: <210230@nixpkgs.nixlore.dev>
References: <210230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210230#issuecomment-1489970174
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ERROR: Could not find a version that satisfies the requirement packaging<22.0 (from cve-bin-tool) (from versions: none)
ERROR: No matching distribution found for packaging<22.0
```
Well, another `postPatch` is needed.
