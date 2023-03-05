From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 2.4.6 -> 2.4.7
Date: Sun, 05 Mar 2023 18:22:36 +0000
Message-ID: <219721.c1455165444@nixpkgs.nixlore.dev>
In-Reply-To: <219721@nixpkgs.nixlore.dev>
References: <219721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219721#issuecomment-1455165444
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, looks like I failed the rebasing from master to staging branch on my previous PR: https://github.com/NixOS/nixpkgs/pull/216674

```console
git rebase --onto upstream/staging upstream/master
git push --force-with-lease
```

did not work.
