From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Thu, 21 Sep 2023 16:20:43 +0000
Message-ID: <255802.c1729902448@nixpkgs.nixlore.dev>
In-Reply-To: <255802@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#issuecomment-1729902448
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that fixes the crash.

I don't really understand why the `let in` was added, though.
