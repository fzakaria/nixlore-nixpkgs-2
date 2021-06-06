From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphinEmuMaster: 5.0-14002 -> 5.0-14345
Date: Sun, 06 Jun 2021 09:44:04 +0000
Message-ID: <125855.c855370288@nixpkgs.nixlore.dev>
In-Reply-To: <125855@nixpkgs.nixlore.dev>
References: <125855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125855#issuecomment-855370288
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the main reason for keeping it on the beta releases is for netplay compatibility. this way, people using dolphin on nixos can (hopefully) be on the same revision as other package managers and be able to do netplay with them. i had intended to keep it updated with every beta, but that hasn't really worked out in practice.

so do you think i should change it to the latest beta (5.0-14344) instead of dev? Maybe we should change the package name to dolphinEmuBeta instead of Master if you plan on keeping it beta and not dev/master...
