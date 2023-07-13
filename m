From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add support for multiple configuration in different files
Date: Thu, 13 Jul 2023 16:39:34 +0000
Message-ID: <243271.r1528807342@nixpkgs.nixlore.dev>
In-Reply-To: <243271@nixpkgs.nixlore.dev>
References: <243271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243271#pullrequestreview-1528807342
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`restartTriggers` should also be changed.

Breaking changes like this need to be added to the release note.  

Also, you can post it on https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574.  Other than that, I do not think we have any infra to notify unstable users breaking changes.
