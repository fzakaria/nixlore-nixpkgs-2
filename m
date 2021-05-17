From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.fancontrol: fix test; clean up module
Date: Mon, 17 May 2021 03:01:41 +0000
Message-ID: <122074.c841947062@nixpkgs.nixlore.dev>
In-Reply-To: <122074@nixpkgs.nixlore.dev>
References: <122074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122074#issuecomment-841947062
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could be that there should be another `users.users.fancontrol` and related group entry. Just to ensure that those uid and gid get generated.
