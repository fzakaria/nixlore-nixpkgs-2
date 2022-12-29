From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: add missing dbus dependency
Date: Thu, 29 Dec 2022 03:20:05 +0000
Message-ID: <194165.c1367046527@nixpkgs.nixlore.dev>
In-Reply-To: <194165@nixpkgs.nixlore.dev>
References: <194165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194165#issuecomment-1367046527
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to finish this off. Upstream doesn't define all dependencies as some are optional. We are therefore doing the right thing here.
