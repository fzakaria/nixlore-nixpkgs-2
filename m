From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Fri, 21 Apr 2023 06:15:43 +0000
Message-ID: <227383.c1517319387@nixpkgs.nixlore.dev>
In-Reply-To: <227383@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383#issuecomment-1517319387
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also you may want to target this at staging, as it causes mass rebuild. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging for instructions.
