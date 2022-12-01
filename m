From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installation-cd: Build Graphical ISOs for aarch64
Date: Thu, 01 Dec 2022 22:15:52 +0000
Message-ID: <188619.c1334517848@nixpkgs.nixlore.dev>
In-Reply-To: <188619@nixpkgs.nixlore.dev>
References: <188619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188619#issuecomment-1334517848
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason why we don't need the vmware/virtualbox stuff anymore?

For clarity, the changes in this PR to only enable them on x86 were required, but Martin has also made those changes in https://github.com/NixOS/nixpkgs/commit/8f366cbfcc62871f481e035984e5932e30d8b0ed and https://github.com/NixOS/nixpkgs/commit/373c1a8e4322ef86f659c29e828b0a82e7df3777.
