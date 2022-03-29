From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pep257: rename to pydocstyle, python3Packages.pytest-pep257: abandoned by upstream
Date: Tue, 29 Mar 2022 08:15:21 +0000
Message-ID: <162222.c1081566672@nixpkgs.nixlore.dev>
In-Reply-To: <162222@nixpkgs.nixlore.dev>
References: <162222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162222#issuecomment-1081566672
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I recall it's, when going from master to staging
```
git rebase --onto upstream/staging upstream/master
git push -f origin HEAD:your_branch
```
and then change in the github ui the target branch from master to staging.
