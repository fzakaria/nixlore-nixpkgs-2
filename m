From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfilezilla: 0.41.0 -> 0.45.0; filezilla: 3.63.1 -> 3.66.4
Date: Sun, 07 Jan 2024 12:09:30 +0000
Message-ID: <231828.c1880041019@nixpkgs.nixlore.dev>
In-Reply-To: <231828@nixpkgs.nixlore.dev>
References: <231828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231828#issuecomment-1880041019
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.66.4 contains the mitigation for CVE-2023-48795.

Looking at the version history it should be fine to backport the upgrade.

https://filezilla-project.org/versions.php?version=3.66.4&oldversion=3.63.1
