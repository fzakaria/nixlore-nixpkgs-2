From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2725,1088} -> {2841,1092}
Date: Sat, 23 Jul 2022 08:50:04 +0000
Message-ID: <181829.c1193089434@nixpkgs.nixlore.dev>
In-Reply-To: <181829@nixpkgs.nixlore.dev>
References: <181829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181829#issuecomment-1193089434
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I just want to point out that the https://github.com/flathub/org.yuzu_emu.yuzu repository has a copy of the compatibility list checked into it. I'm not sure if that is useful or not. 

Thanks for letting us know! This is very useful, we could update the compatibly list automatically with the update script based on that. I'll get on that as soon as I can.

> From what I've been able to derive, the compatibility list hasn't changed since 2022-02-07 aka Feb 7th. From what I can gather the system that takes compatibility reports and outputs the ratings needs to be redesigned, and somebody _IS_ working on it. 

That's a shame. Seeing how upstream does still include it i think we should as well, it's better than nothing i suppose. Hope they'll finish the redesign soon :)
