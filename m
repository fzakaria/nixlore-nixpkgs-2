From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Fri, 07 Apr 2023 05:44:03 +0000
Message-ID: <225044.r1375844417@nixpkgs.nixlore.dev>
In-Reply-To: <225044@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#pullrequestreview-1375844417
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Explicitly setting `duneVersion = "2";` just creates technical dept.
