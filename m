From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maestral-qt: 1.1.0 -> 1.2.0
Date: Tue, 22 Sep 2020 15:57:50 +0000
Message-ID: <98113.r493616192@nixpkgs.nixlore.dev>
In-Reply-To: <98113@nixpkgs.nixlore.dev>
References: <98113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98113#pullrequestreview-493616192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIT:
The maestral and dropbox commits should have the appropriate pythonPackages prefix to them (E.g):
```
pythonPackages.maestral: <subject>
```
