From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Wed, 27 Jan 2021 02:05:21 +0000
Message-ID: <106696.c767959920@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#issuecomment-767959920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Airflow has a lot of dependencies and I am afraid this kind of work will be needed before every NixOS release. :/

This is not about a pre-release bump, this is about at least three CVEs that need to be addressed *during* the release cycle. Please see https://github.com/NixOS/nixpkgs/issues/106671.
