From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build on darwin
Date: Tue, 11 May 2021 10:20:04 +0000
Message-ID: <122475.c838220668@nixpkgs.nixlore.dev>
In-Reply-To: <122475@nixpkgs.nixlore.dev>
References: <122475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122475#issuecomment-838220668
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephank yes, I've just moved it for you (requires rebasing onto `git merge-base origin/staging origin/master` to prevent CI from "spamming" people when switching the base branch on GH).
