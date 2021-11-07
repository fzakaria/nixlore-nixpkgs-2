From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea module creates system user and group without reproducible UID/GID
Date: Sun, 07 Nov 2021 22:51:13 +0000
Message-ID: <145014.c962695608@nixpkgs.nixlore.dev>
In-Reply-To: <145014@nixpkgs.nixlore.dev>
References: <145014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145014#issuecomment-962695608
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only declare UIDs/GIDs statically if we have a reason to. Please elaborate why this is the case here.
