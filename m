From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicacy: 2.3.0 -> 2.7.2
Date: Tue, 29 Dec 2020 00:23:11 +0000
Message-ID: <107767.r559340559@nixpkgs.nixlore.dev>
In-Reply-To: <107767@nixpkgs.nixlore.dev>
References: <107767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107767#pullrequestreview-559340559
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kind of small, but
To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit message name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

in your case, the commit message should be:
```
duplicacy: 2.3.0 -> 2.7.2
```
missing `:`, and should be lower case

otherwise, LGTM
