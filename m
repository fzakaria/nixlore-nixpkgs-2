From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose2: init at 2.0.1
Date: Thu, 14 Oct 2021 21:54:49 +0000
Message-ID: <141366.c943765408@nixpkgs.nixlore.dev>
In-Reply-To: <141366@nixpkgs.nixlore.dev>
References: <141366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141366#issuecomment-943765408
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance this looks good to me, but I don't have time to really check it out. IMO it would be good to replace the existing `docker-compose` package with https://github.com/docker/compose-switch, but that should be probably done as a separate PR.
