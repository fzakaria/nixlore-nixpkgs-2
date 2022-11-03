From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa, cups: fix build on darwin
Date: Thu, 03 Nov 2022 15:15:01 +0000
Message-ID: <199338.r1167112024@nixpkgs.nixlore.dev>
In-Reply-To: <199338@nixpkgs.nixlore.dev>
References: <199338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199338#pullrequestreview-1167112024
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should not go to staging.

FYI, for going from master to staging, you can simply change the base in the original PR.   
Staging is master + extra, so unless there's a merge conflict with staging, you don't need to rebase or make a new PR.
