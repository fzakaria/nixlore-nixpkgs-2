From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_adoptopenjdk-bin:_11.0.9_->_11.0.10,_15.0.1_->_?= =?utf-8?q?15.0.2,_8.0.272_->_8.0=E2=80=A6?=
Date: Sun, 21 Feb 2021 05:28:10 +0000
Message-ID: <113120.c782802624@nixpkgs.nixlore.dev>
In-Reply-To: <113120@nixpkgs.nixlore.dev>
References: <113120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113120#issuecomment-782802624
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is wrong. This PR should contain only two commits. Could you try the following commands?

```
git fetch upstream staging:staging
git rebase staging
```
