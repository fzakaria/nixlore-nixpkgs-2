From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [20.09] nixUnstable: 2.4pre20201205_a5d85d0 -> 2.4pre20210308_1c0e3e4, hydra-unstable: 2020-10-20 -> 2021-03-10
Date: Thu, 11 Mar 2021 15:39:08 +0000
Message-ID: <115947.c796827061@nixpkgs.nixlore.dev>
In-Reply-To: <115947@nixpkgs.nixlore.dev>
References: <115947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115947#issuecomment-796827061
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no other package currently depends on lowdown as a library

Not in Nixpkgs perhaps. For a simple package like lowdown, isn't it just as easy to duplicate it, so we have a `lowdown_0_8` package next to the old `lowdown`?
