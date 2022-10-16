From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iotop: CONFIG_TASK_DELAY_ACCT not enabled in kernel
Date: Sun, 16 Oct 2022 01:00:58 +0000
Message-ID: <160361.c1279862970@nixpkgs.nixlore.dev>
In-Reply-To: <160361@nixpkgs.nixlore.dev>
References: <160361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160361#issuecomment-1279862970
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with iotop-c you can press `Ctrl-T` to toggle `task_delayacct` because our kernel is built with the required option

not our bug
