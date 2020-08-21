From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r20.03] sigil: 0.9.14 -> 0.9.16, addressing CVE-2019-14452
Date: Fri, 21 Aug 2020 23:29:42 +0000
Message-ID: <95583.c678555694@nixpkgs.nixlore.dev>
In-Reply-To: <95583@nixpkgs.nixlore.dev>
References: <95583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95583#issuecomment-678555694
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, then this PR didn't break it for wayland, because it never worked on 20.03 anyways. @mweinelt I believe you mistakenly answered in https://github.com/NixOS/nixpkgs/pull/95583#issuecomment-677526799 then, because the current version on master isn't 0.9.14 but rather 1.3.0. For the future please make sure to compare PRs against the base branch and not master :)
