From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: add auto-updater script
Date: Thu, 05 Nov 2020 09:33:27 +0000
Message-ID: <102694.c722258891@nixpkgs.nixlore.dev>
In-Reply-To: <102694@nixpkgs.nixlore.dev>
References: <102694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102694#issuecomment-722258891
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also just merge this update script but not add slack to nixpkgs-upkeep. I'd imagine that @r-ryantm could use an update script like this anyhow. 

OTOH, if you're opposed to update scripts in nixpkgs that may not be favorable. As another option, this script could be added to nixpkgs-upkeep but not nixpkgs and run "out of sight, out of mind".

Wdyt?
