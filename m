From: "ch1bo" <ch1bo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on startup
Date: Mon, 15 Mar 2021 08:22:24 +0000
Message-ID: <114468.c799216918@nixpkgs.nixlore.dev>
In-Reply-To: <114468@nixpkgs.nixlore.dev>
References: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468#issuecomment-799216918
X-GitHub-Login: ch1bo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some time (or maybe only when run through systemd?) the client crashed again. Unfortunately I have no time now to debug this further and needed to revert back to 3.0.3 (the one used in release-20.09).
