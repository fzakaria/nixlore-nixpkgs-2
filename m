From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbt CLI (data build tool)
Date: Thu, 09 Mar 2023 08:40:17 +0000
Message-ID: <137292.c1461571795@nixpkgs.nixlore.dev>
In-Reply-To: <137292@nixpkgs.nixlore.dev>
References: <137292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137292#issuecomment-1461571795
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To everyone subscribed here:

I've packaged dbt-core in https://github.com/NixOS/nixpkgs/pull/220305 .
I want to evaluate it for a new project but I'm new to dbt so it would be great if someone could help with testing and improving that PR.
For example I think the built-in Postgres plugin is currently missing. Not sure if anything else is missing.
Tests currently cannot be run (see comment in the nix file).
