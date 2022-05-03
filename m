From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Tue, 03 May 2022 11:56:32 +0000
Message-ID: <170641.r960251539@nixpkgs.nixlore.dev>
In-Reply-To: <170641@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#pullrequestreview-960251539
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would've written the `themeInstallSteps` a bit differently, using `srcs` and `fetchzip` to get automatic unpacking and such.
