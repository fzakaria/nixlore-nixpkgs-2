From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riffdiff: 2.25.0 -> 2.25.2
Date: Fri, 25 Aug 2023 17:25:44 +0000
Message-ID: <251392.r1596188656@nixpkgs.nixlore.dev>
In-Reply-To: <251392@nixpkgs.nixlore.dev>
References: <251392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251392#pullrequestreview-1596188656
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Tested locally on `x86_64` with:
- `riff --version`
- `riff --help`
- `diff file1 file2 | riff`

Reviewed-by: mfrw <mfrw@users.noreply.github.com>
