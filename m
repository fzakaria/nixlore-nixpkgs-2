From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 0.2.2 -> 0.2.3
Date: Fri, 25 Jun 2021 05:50:50 +0000
Message-ID: <105862.c868222969@nixpkgs.nixlore.dev>
In-Reply-To: <105862@nixpkgs.nixlore.dev>
References: <105862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105862#issuecomment-868222969
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/duckdb/duckdb/releases/tag/v0.2.7
```Note: This release introduces a backwards-incompatible change to the on-disk storage format. We suggest you use the EXPORT DATABASE command with the old version followed by IMPORT DATABASE with the new version to migrate your data. See the documentation for details.```
duckdb has this for every release, what should be done about that?
