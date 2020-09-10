From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zict: disable python 2 and 3.5.
Date: Thu, 10 Sep 2020 02:23:30 +0000
Message-ID: <97605.r485520291@nixpkgs.nixlore.dev>
In-Reply-To: <97605@nixpkgs.nixlore.dev>
References: <97605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97605#pullrequestreview-485520291
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM, minus change to clearer ``pythonOlder``
* [ ] commits should be broken up, one per file.
* [x] builds via ``nix-review``

```
1 package removed:
python2.7-zict (†2.0.0)
```
