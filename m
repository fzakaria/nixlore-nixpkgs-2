From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmicrohttpd: Apply patch for CVE-2023-27371
Date: Sun, 26 Mar 2023 12:11:32 +0000
Message-ID: <221837.r1358006710@nixpkgs.nixlore.dev>
In-Reply-To: <221837@nixpkgs.nixlore.dev>
References: <221837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221837#pullrequestreview-1358006710
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This likely need to target `staging`, `systemd` depends on it so the number of rebuilds is not small.
