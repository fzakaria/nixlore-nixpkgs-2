From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life mongodb versions
Date: Tue, 21 Feb 2023 00:01:08 +0000
Message-ID: <195448.c1437680722@nixpkgs.nixlore.dev>
In-Reply-To: <195448@nixpkgs.nixlore.dev>
References: <195448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195448#issuecomment-1437680722
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want the following gone before the 23.05 branch-off:

- ~~mongodb-3_4~~
- ~~mongodb-3_6~~
- ~~mongodb-4_0~~ 
- mongodb-4_2 (eol 2023/04/01)

All of these have reached their end of life, and we cannot keep them around
