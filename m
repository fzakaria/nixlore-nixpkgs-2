From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update ROCm to 3.9.0
Date: Wed, 04 Nov 2020 08:05:54 +0000
Message-ID: <102602.c721576517@nixpkgs.nixlore.dev>
In-Reply-To: <102602@nixpkgs.nixlore.dev>
References: <102602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102602#issuecomment-721576517
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't yet had a chance to test, but I'm curious if we will feel some of the issues with the 3.9 release, such as these [changes to rocm-smi](https://github.com/RadeonOpenCompute/ROCm/issues/1274).

Thanks for pointing to this issue. Let me know if it works. If not, I will remove the update of rocm-smi from this PR.
