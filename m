From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.12 -> 0.1.1
Date: Sun, 20 Nov 2022 08:35:22 +0000
Message-ID: <197336.c1321070293@nixpkgs.nixlore.dev>
In-Reply-To: <197336@nixpkgs.nixlore.dev>
References: <197336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197336#issuecomment-1321070293
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gvolpe Yeah, I'm not sure.  Maybe r-ryantm sees that fetchgit is being used with a commit, and just tries to use the latest commit from the repo?  And its not smart enough to either see that it is the same version, or update to the version string as well?
