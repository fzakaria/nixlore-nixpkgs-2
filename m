From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.discordpy: remove overly restrictive version constraints
Date: Mon, 21 Dec 2020 11:18:24 +0000
Message-ID: <106869.c748921186@nixpkgs.nixlore.dev>
In-Reply-To: <106869@nixpkgs.nixlore.dev>
References: <106869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106869#issuecomment-748921186
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Upstream [allows](https://github.com/Rapptz/discord.py/commit/7f3737fcc2fc32078b0904131adcaa75d5eda942) now `< aiohttp-3.8.0`. Unfortunately this change was not released yet.
