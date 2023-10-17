From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasional `pkgs/by-name` checkout failure
Date: Tue, 17 Oct 2023 22:59:36 +0000
Message-ID: <256756.c1767322656@nixpkgs.nixlore.dev>
In-Reply-To: <256756@nixpkgs.nixlore.dev>
References: <256756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256756#issuecomment-1767322656
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the solution: https://docs.github.com/en/rest/guides/using-the-rest-api-to-interact-with-your-git-database?apiVersion=2022-11-28#checking-mergeability-of-pull-requests

See also https://docs.github.com/en/rest/pulls/pulls?apiVersion=2022-11-28#get-a-pull-request
