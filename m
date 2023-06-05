From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enrich PostgreSQL ensure users and databases support
Date: Mon, 05 Jun 2023 17:05:25 +0000
Message-ID: <203474.c1577162114@nixpkgs.nixlore.dev>
In-Reply-To: <203474@nixpkgs.nixlore.dev>
References: <203474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203474#issuecomment-1577162114
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the mechanism to set the database owner implemented here solves #216989. Looking forward to seeing this merged! Note that the manual section on Nextcloud should be updated to include setting the owner.
