From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyhamcrest: 2.0.3 -> 2.0.4
Date: Sun, 21 Aug 2022 02:34:19 +0000
Message-ID: <185724.c1221453889@nixpkgs.nixlore.dev>
In-Reply-To: <185724@nixpkgs.nixlore.dev>
References: <185724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185724#issuecomment-1221453889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild count is very inflated by home-assistant-component-tests but even without them this triggers 1300 rebuilds, so it must go to staging.
