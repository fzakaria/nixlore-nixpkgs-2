From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] dpdk-kmods: init at 2021-04-21
Date: Sat, 03 Jul 2021 04:06:22 +0000
Message-ID: <126738.c873340935@nixpkgs.nixlore.dev>
In-Reply-To: <126738@nixpkgs.nixlore.dev>
References: <126738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126738#issuecomment-873340935
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this backport fix #127275 ?

Not at all dpdk is a userspace networking framework and not a GPU driver.
