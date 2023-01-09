From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-01-05
Date: Mon, 09 Jan 2023 00:01:25 +0000
Message-ID: <209180.c1374965409@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180#issuecomment-1374965409
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running ../testsuite/runtest.main/nested/testsuite/bug.test/pr42399-sub.exp ...
parent: sync byte write: broken pipe
```

This seems to be the issue for both unresolved tests.
