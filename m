From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 08:29:26 +0000
Message-ID: <182218.r1048514105@nixpkgs.nixlore.dev>
In-Reply-To: <182218@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#pullrequestreview-1048514105
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the work! My first PR was an xp-pen driver as well :)

IMO the existing `pentablet-driver` package should be renamed to `xp-pen-g430-driver` or something along those lines, as according to the homepage its just for the "xp-pen Star G430" tablet. I would do this myself as I maintain that package, but I currently don't have access to my computer.

 Maybe these could be put in the same folder, something like `xp-pen-drivers`.
