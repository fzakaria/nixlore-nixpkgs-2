From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelImg: 1.8.1 -> 1.8.3
Date: Thu, 20 Aug 2020 07:34:16 +0000
Message-ID: <92916.c677426967@nixpkgs.nixlore.dev>
In-Reply-To: <92916@nixpkgs.nixlore.dev>
References: <92916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92916#issuecomment-677426967
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, can't start it with nix-review, could be because I'm on stable and something with QT changed between stable and unstable:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
