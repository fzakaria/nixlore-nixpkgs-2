From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: package pool and c variants
Date: Sun, 14 Aug 2022 17:29:53 +0000
Message-ID: <186632.c1214419541@nixpkgs.nixlore.dev>
In-Reply-To: <186632@nixpkgs.nixlore.dev>
References: <186632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186632#issuecomment-1214419541
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more typos squashed.

```patch
-    # apply patches to base rpeo
+    # apply patches to base repo
     inherit patches;
```
