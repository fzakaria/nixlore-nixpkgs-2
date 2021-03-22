From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.java: init at 0.76.0
Date: Mon, 22 Mar 2021 20:44:43 +0000
Message-ID: <116941.c804381754@nixpkgs.nixlore.dev>
In-Reply-To: <116941@nixpkgs.nixlore.dev>
References: <116941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116941#issuecomment-804381754
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has been broken without response by the author or committer for 2 days, I'm inclined to just revert this instead of blocking `nixos-unstable-small` for longer.

The issue is I'm not sure what the correct course of action is. Remove the check or add a version to `jdk` on darwin?

**cc** @SuperSandro2000 @jonringer
