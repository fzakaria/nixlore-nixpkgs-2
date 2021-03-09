From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Babel: 2.7.0 -> 2.9.0
Date: Tue, 09 Mar 2021 00:59:19 +0000
Message-ID: <115403.c793221668@nixpkgs.nixlore.dev>
In-Reply-To: <115403@nixpkgs.nixlore.dev>
References: <115403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115403#issuecomment-793221668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not merge master into master. That seems to break the rebase action. I think the best solution to this is if you would create a new PR based on staging and do not try to convert this PR onto another target branch.
