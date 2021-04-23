From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Fri, 23 Apr 2021 05:10:13 +0000
Message-ID: <119285.c825390162@nixpkgs.nixlore.dev>
In-Reply-To: <119285@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#issuecomment-825390162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build requires the .git directory sadly

Can we patch this? fetchFromGitLab should also support leaveDotGit.
