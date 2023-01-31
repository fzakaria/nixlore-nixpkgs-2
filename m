From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.11] logseq: 0.8.11 -> 0.8.16
Date: Tue, 31 Jan 2023 21:47:38 +0000
Message-ID: <213838.c1411113164@nixpkgs.nixlore.dev>
In-Reply-To: <213838@nixpkgs.nixlore.dev>
References: <213838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213838#issuecomment-1411113164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to cherry-pick all intermediate commits as well.

```
63f96b8e028 logseq: 0.8.15 -> 0.8.16
f2ad82a0689 logseq: add changelog to meta
21e5373d9ef logseq: 0.8.12 -> 0.8.15
eb10cd09636 logseq: 0.8.11 -> 0.8.12
