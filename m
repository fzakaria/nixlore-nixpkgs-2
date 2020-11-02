From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken pipe error on docker layer creation
Date: Mon, 02 Nov 2020 18:18:42 +0000
Message-ID: <101403.r521884827@nixpkgs.nixlore.dev>
In-Reply-To: <101403@nixpkgs.nixlore.dev>
References: <101403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101403#pullrequestreview-521884827
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please target `release-20.09`, `nixos-20.09` is a protected branch

To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit message name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

in your case, the commit message should be:
```
docker: Fix broken pipe error on layer creation
```
