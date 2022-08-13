From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2841,1092} -> {2901,1131}
Date: Sat, 13 Aug 2022 15:27:31 +0000
Message-ID: <186450.c1214176839@nixpkgs.nixlore.dev>
In-Reply-To: <186450@nixpkgs.nixlore.dev>
References: <186450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186450#issuecomment-1214176839
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason why I updated, is that (at least on my system) the current mainline in nixpkgs has unusually low performance, which is not the case with the EA version currently in nixpkgs or the current mainline. But that might very well be just an issue for me and I can just use a different version for the time being

Hmm, it might be worth checking if we can just update mainline to the latest version where the old patch (with only free icons) applies, if it's any better there.
