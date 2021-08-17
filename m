From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wooting: add xinput support
Date: Tue, 17 Aug 2021 21:22:46 +0000
Message-ID: <105370.c900640112@nixpkgs.nixlore.dev>
In-Reply-To: <105370@nixpkgs.nixlore.dev>
References: <105370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105370#issuecomment-900640112
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too think there's no need (at least in the meantime) to create a package just for the udev rules. And it'd be better to add them to the service directly. Also, there's a CI error now.
