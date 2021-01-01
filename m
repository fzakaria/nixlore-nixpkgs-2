From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt514.qtwebkit: Fix patch applying
Date: Fri, 01 Jan 2021 01:09:55 +0000
Message-ID: <107898.c753236137@nixpkgs.nixlore.dev>
In-Reply-To: <107898@nixpkgs.nixlore.dev>
References: <107898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107898#issuecomment-753236137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch fails to apply because there is no file named ``Source/WTF/wtf/PlatformMac.cmake`` and I could not find a similar file.
