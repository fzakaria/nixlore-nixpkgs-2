From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgroonga: 2.3.9 -> 2.4.0
Date: Wed, 12 Oct 2022 05:26:55 +0000
Message-ID: <195161.r1138459295@nixpkgs.nixlore.dev>
In-Reply-To: <195161@nixpkgs.nixlore.dev>
References: <195161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195161#pullrequestreview-1138459295
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I diffed the actual tarball contents and confirmed nothing but packaging had changed (along with the version bump). I updated the extension in my PostgreSQL 14.5 on NixOS master and confirmed I could still use PGroonga's operators.

Reviewed-by: ivan <ivan@users.noreply.github.com>
