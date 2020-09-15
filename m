From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ipython: 7.17 -> 7.16.1 (downgrade on Python 3.6 for compatibility)
Date: Tue, 15 Sep 2020 06:15:41 +0000
Message-ID: <98024.r488354488@nixpkgs.nixlore.dev>
In-Reply-To: <98024@nixpkgs.nixlore.dev>
References: <98024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98024#pullrequestreview-488354488
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit message name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

in your case, the commit message should be:
```
python36Packages: disable
```
cc @FRidh
