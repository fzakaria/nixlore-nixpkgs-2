From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: embed version and git revision
Date: Sat, 21 May 2022 19:33:22 +0000
Message-ID: <173914.c1133756984@nixpkgs.nixlore.dev>
In-Reply-To: <173914@nixpkgs.nixlore.dev>
References: <173914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173914#issuecomment-1133756984
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the input-remapper packaged I ended up hardcoding the revision to get around the issues with leaveDotGit.

I'd love to know if there's a better approach.
