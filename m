From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra_unstable: 2022-06-16 -> 2022-06-30
Date: Sat, 02 Jul 2022 07:49:19 +0000
Message-ID: <179722.c1172855760@nixpkgs.nixlore.dev>
In-Reply-To: <179722@nixpkgs.nixlore.dev>
References: <179722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179722#issuecomment-1172855760
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The yath / Test2 harness thingey should accept this to change the default timeout from 60 seconds to 240 seconds. The hydra-init was also timing out for me when I was hacking on this while my PC was overloaded.

Can't the timeout be set globally in some sort of entrypoint?
