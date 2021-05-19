From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mark wayland broken on Darwin/Big Sur
Date: Wed, 19 May 2021 16:55:02 +0000
Message-ID: <123686.r663450196@nixpkgs.nixlore.dev>
In-Reply-To: <123686@nixpkgs.nixlore.dev>
References: <123686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123686#pullrequestreview-663450196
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
wayland: mark broken for darwin
```
also, in the commit message, can you add some details. The code comment should suffice :)
