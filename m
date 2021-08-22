From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: split outputs
Date: Sun, 22 Aug 2021 21:08:12 +0000
Message-ID: <135343.c903330722@nixpkgs.nixlore.dev>
In-Reply-To: <135343@nixpkgs.nixlore.dev>
References: <135343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135343#issuecomment-903330722
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm is it really worth it to split the package for one manpage?

```
╰─ % wc -c ./result/share/man/man1/update-mime-database.1.gz
780 ./result/share/man/man1/update-mime-database.1.gz
```
