From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phosh: add Phosh, the Phone Shell
Date: Wed, 04 May 2022 04:13:39 +0000
Message-ID: <153940.c1116910274@nixpkgs.nixlore.dev>
In-Reply-To: <153940@nixpkgs.nixlore.dev>
References: <153940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153940#issuecomment-1116910274
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied this to my pinephone config (https://github.com/Mindavi/pinephone-nixos-config/commit/effa803dac297c98c1ac22ff52c7366abd5d1ab3) and rebuilt. It works fine for me.

Also running with the 5.17-rc7 kernel for now.

With the suggestion from jtojnar and maybe an assertion that gdm (or any display manager?) is not enabled, should be good to go as a first version.

![eye candy](https://user-images.githubusercontent.com/9799623/166622496-73d2d3b8-0313-4318-849b-8149016a11c2.jpg)
