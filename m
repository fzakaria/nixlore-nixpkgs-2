From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvc: add missing dependency for GCS support
Date: Fri, 24 Jun 2022 14:29:06 +0000
Message-ID: <178263.c1165632110@nixpkgs.nixlore.dev>
In-Reply-To: <178263@nixpkgs.nixlore.dev>
References: <178263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178263#issuecomment-1165632110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed to build. If it still fails with the new eval then this needs fixing.

```
ERROR: Could not find a version that satisfies the requirement dvc-render==0.0.5 (from dvc) (from versions: none)
ERROR: No matching distribution found for dvc-render==0.0.5
```


@ofborg eval
