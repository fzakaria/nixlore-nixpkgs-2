From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [22.11] argocd: 2.5.2 -> 2.5.8
Date: Sat, 04 Feb 2023 11:32:07 +0000
Message-ID: <214423.c1416728325@nixpkgs.nixlore.dev>
In-Reply-To: <214423@nixpkgs.nixlore.dev>
References: <214423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214423#issuecomment-1416728325
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the changes backward compatible?

Based on releases changelog and https://argo-cd.readthedocs.io/en/stable/operator-manual/upgrading/overview/, yes.

```
The patch release does not introduce any breaking changes. So if you are upgrading from v1.5.1 to v1.5.3 there should be no special instructions to follow.
```
