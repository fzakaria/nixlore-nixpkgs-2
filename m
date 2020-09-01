From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godu: init at 1.3.0
Date: Tue, 01 Sep 2020 05:06:18 +0000
Message-ID: <96282.c684258187@nixpkgs.nixlore.dev>
In-Reply-To: <96282@nixpkgs.nixlore.dev>
References: <96282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96282#issuecomment-684258187
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added the patch and vendoring deltas, can squash for final pull in if required.

Yep, please squash the commits into two. One one where you add yourself to the maintainers list with the message

```
maintainers: add rople380
```

The other where you add the derivation with the message (at least the first line):

```
godu: init at 1.3.0
```
