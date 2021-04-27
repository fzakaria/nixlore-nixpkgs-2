From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically formatting nixpkgs
Date: Tue, 27 Apr 2021 17:13:05 +0000
Message-ID: <120832.c827771606@nixpkgs.nixlore.dev>
In-Reply-To: <120832@nixpkgs.nixlore.dev>
References: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832#issuecomment-827771606
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nitpicky formatting requests should be eliminated

I think that could be done by adding a GitHub workflow `/format` that formats all touched files with the blessed formatting tool. Maybe even do a `filter-branch`?
