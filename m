From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: 5.1.59 -> 8.0.31
Date: Thu, 01 Dec 2022 16:44:11 +0000
Message-ID: <203662.c1334051205@nixpkgs.nixlore.dev>
In-Reply-To: <203662@nixpkgs.nixlore.dev>
References: <203662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203662#issuecomment-1334051205
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively for 22.11 we tag `mysql_jdbc` with `knownVulnerabilities` and we add a `mysql_jdbc8` package that we can use for the dependents. It will see what I can do tomorrow or this week end.
