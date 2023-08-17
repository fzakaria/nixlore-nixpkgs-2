From: "sequencer" <sequencer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jcef: 654 -> 672
Date: Thu, 17 Aug 2023 02:25:57 +0000
Message-ID: <245717.c1681515495@nixpkgs.nixlore.dev>
In-Reply-To: <245717@nixpkgs.nixlore.dev>
References: <245717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245717#issuecomment-1681515495
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is required for new JetBrains IDEs:
```
2023-08-17 10:24:29,110 [   7735]   WARN - #c.i.u.j.JBCefApp - JCEF: minimum supported API version is 1.12, current is 1.10 (Use JBR bundled with the IDE)
```
