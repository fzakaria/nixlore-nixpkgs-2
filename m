From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Sun, 12 Dec 2021 21:42:30 +0000
Message-ID: <141398.c991975737@nixpkgs.nixlore.dev>
In-Reply-To: <141398@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#issuecomment-991975737
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build glibc
@ofborg test systemd
