From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moved pyradio from radio/ into audio/ folder
Date: Sat, 18 Sep 2021 13:25:25 +0000
Message-ID: <138414.c922276287@nixpkgs.nixlore.dev>
In-Reply-To: <138414@nixpkgs.nixlore.dev>
References: <138414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138414#issuecomment-922276287
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixup the commits with rebase https://git-rebase.io/#fixup

and reword the commit to follow the commit format in [contributing.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes)

```
git rebase -i HEAD~2
```

change them to 
```
reword commithash commitname
fixup commithash commitname
```
