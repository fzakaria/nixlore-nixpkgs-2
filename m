From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pygls: unpin pydantic
Date: Tue, 11 Jan 2022 17:57:04 +0000
Message-ID: <154311.r849549236@nixpkgs.nixlore.dev>
In-Reply-To: <154311@nixpkgs.nixlore.dev>
References: <154311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154311#pullrequestreview-849549236
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/154311

2 packages failed to build:
python310Packages.jedi-language-server python39Packages.jedi-language-server

3 packages built:
cmake-language-server python310Packages.pygls python39Packages.pygls
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
