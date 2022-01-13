From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:59:56 +0000
Message-ID: <154764.r851662817@nixpkgs.nixlore.dev>
In-Reply-To: <154764@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#pullrequestreview-851662817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please split your PRs into smaller ones if you want them to be merged in time.

Please add a pythonImportsCheck to all packages.

Also can we identify the commit that causes 500+ rebuilds and push that to staging? I guess it is eventlet.

@mkg20001 do you want to maintain the packages in this PR? Also your commits are not verified.
