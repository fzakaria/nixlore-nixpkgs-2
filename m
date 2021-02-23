From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 14:06:32 +0000
Message-ID: <114024.r596337653@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#pullrequestreview-596337653
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Amazing work! The games I play on Steam all work flawlessly.

SteamVR isn't reacting to the presence sensor or the base stations existence but that also happens when I revert the patches; I'll have to test that after the next reboot.  
I also noticed this PR fixes https://github.com/NixOS/nixpkgs/issues/92795, thank you!

I have some small comments and questions:

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
