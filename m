From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine fails to compile on master
Date: Sat, 19 Mar 2022 15:36:14 +0000
Message-ID: <164738.c1073030837@nixpkgs.nixlore.dev>
In-Reply-To: <164738@nixpkgs.nixlore.dev>
References: <164738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164738#issuecomment-1073030837
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that would make a lot of sense. Was confused about there being no errors as well, but I thought I may have missed it or something. I did notice it using 16gb of ram (all I have), and the swapfile as well but I never saw both max out. Assumed my entire computer would deadlock if that's the case.

I'll close this issue if hydra successfully builds it 👍
