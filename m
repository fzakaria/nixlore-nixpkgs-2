From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] pianoteq: Submit/pianoteq version update
Date: Fri, 23 Jun 2023 07:33:06 +0000
Message-ID: <239281.c1603857166@nixpkgs.nixlore.dev>
In-Reply-To: <239281@nixpkgs.nixlore.dev>
References: <239281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239281#issuecomment-1603857166
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks for the updates!
A few things to fix:
- There are two seemingly identical commits.
- There's a merge from master, please don't do that.
- Did you use some sort of automated formatting tool? There's some odd formatting there e.g. no spaces in lists, I don't think that's typical for nixpkgs. Also it's best in general to keep formatting changes in  commits separate from actual changes.
