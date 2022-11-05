From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt{5,6}: disable QML disk cache by default
Date: Sat, 05 Nov 2022 01:42:45 +0000
Message-ID: <197010.c1304371465@nixpkgs.nixlore.dev>
In-Reply-To: <197010@nixpkgs.nixlore.dev>
References: <197010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197010#issuecomment-1304371465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this is related to this PR or not: I just rebooted not the first time with this and suddenly my sddm was no longer loading. Removin ``/var/lib/sddm`` seems to have fixed it.
