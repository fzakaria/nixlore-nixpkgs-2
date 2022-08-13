From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2841,1092} -> {2901,1131}
Date: Sat, 13 Aug 2022 15:04:30 +0000
Message-ID: <186450.c1214173708@nixpkgs.nixlore.dev>
In-Reply-To: <186450@nixpkgs.nixlore.dev>
References: <186450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186450#issuecomment-1214173708
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure if we should wait until there is a patch available to replace all unfree icons or if we should merge this and accept the rebuilds it will cause for users.


I do think it'd be better to wait in this case, as I believe the author of the PR we're patching in is planning on converting to the nonfree icons to free ones. We've updated not too long ago anyways, as far as I know theres no major features added in these updates.

Adding cc-by-nd-30 licensed icons in that patch kind of defeats its point.
