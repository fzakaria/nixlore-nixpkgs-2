From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solvespace: refactor at version 3.0
Date: Mon, 14 Feb 2022 12:54:45 +0000
Message-ID: <159758.c1039052114@nixpkgs.nixlore.dev>
In-Reply-To: <159758@nixpkgs.nixlore.dev>
References: <159758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159758#issuecomment-1039052114
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found myself not that familiar with what is happening here... I see this from the log:

```
remote: Total 668 (delta 277), reused 434 (delta 227), pack-reused 0
Receiving objects: 100% (668/668), 2.64 MiB | 8.67 MiB/s, done.
Resolving deltas: 100% (277/277), done.
From https://github.com/solvespace/solvespace
 * branch            refs/pull/1088/head -> FETCH_HEAD
Switched to a new branch 'fetchgit'
```

So looks like this is fetching [a pull request](https://github.com/solvespace/solvespace/pull/1088/commits/7086984247de1f2f9f07a0edfbecf4b3e6e08ea3)?
