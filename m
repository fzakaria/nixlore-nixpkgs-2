From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanup kernel options
Date: Sun, 19 Jun 2022 19:46:49 +0000
Message-ID: <141505.c1159799561@nixpkgs.nixlore.dev>
In-Reply-To: <141505@nixpkgs.nixlore.dev>
References: <141505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141505#issuecomment-1159799561
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope I did the right thing with the old options, please check. Not quite sure what `CIFS_WEAK_PW_HASH` is about anyway..

https://github.com/NixOS/nixpkgs/pull/164906 is a partial duplicate with proper references as to why respective options should be removed/set conditionally.
