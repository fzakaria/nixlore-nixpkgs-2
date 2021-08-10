From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] gpsd: 3.22 -> 3.23
Date: Tue, 10 Aug 2021 12:25:22 +0000
Message-ID: <133367.c895984936@nixpkgs.nixlore.dev>
In-Reply-To: <133367@nixpkgs.nixlore.dev>
References: <133367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133367#issuecomment-895984936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport required due to broken GPS clock overflow after 2021-10-23.
