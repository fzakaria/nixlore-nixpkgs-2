From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix libdbusmenu on kde
Date: Mon, 13 Feb 2023 09:47:29 +0000
Message-ID: <210593.c1427635840@nixpkgs.nixlore.dev>
In-Reply-To: <210593@nixpkgs.nixlore.dev>
References: <210593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210593#issuecomment-1427635840
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you fix the typos in the commit messages?

```
vscode: fixing libdbudmenu on kde
vscode: fix attach debbugger to node process functionality
```

`libdbudmenu` -> `libdbusmenu`

`debbugger` -> `debugger`

This is important so one can later quickly search for commits using `git log -S`.

Otherwise, this PR is looking good :)
