From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: 3.2.2 -> 3.4.0
Date: Mon, 22 May 2023 11:38:54 +0000
Message-ID: <230737.c1557063412@nixpkgs.nixlore.dev>
In-Reply-To: <230737@nixpkgs.nixlore.dev>
References: <230737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230737#issuecomment-1557063412
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do indeed re-add the old releases, as long as they're marked with their `knownVulnerabilities` I'll approve them.

Thanks. Here's the PR: https://github.com/NixOS/nixpkgs/pull/233392

> The "security" tag

Dropping a package the moment a package has a CVE associated with it is not a practical security policy. I agree with adding `knowVulnerabilities`.

> If you're on the maintainers list you should have been added to the NixOS/nixpkgs-maintainers team

I got an invite mail, but it expired by the time I clicked the link. I'll ask on matrix about getting added.
