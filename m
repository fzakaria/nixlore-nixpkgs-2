From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arjun: init at 2.2.1
Date: Sun, 01 Oct 2023 08:58:51 +0000
Message-ID: <258344.c1742012413@nixpkgs.nixlore.dev>
In-Reply-To: <258344@nixpkgs.nixlore.dev>
References: <258344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258344#issuecomment-1742012413
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
git reset --hard HEAD~4
git push -f
```

To keep the commit history clean it could be worth thinking about remove my two commits as well and fix it in the initial commit. So we would end-up with:

```
arjun: init at 2.2.1
maintainers: add octodi
```
