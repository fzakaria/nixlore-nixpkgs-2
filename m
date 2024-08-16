From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma overrides user defined defaultFonts
Date: Fri, 16 Aug 2024 08:20:04 +0000
Message-ID: <157018.c2293054739@nixpkgs.nixlore.dev>
In-Reply-To: <157018@nixpkgs.nixlore.dev>
References: <157018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157018#issuecomment-2293054739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE wants to manage the user fonts settings and does so. I don't think we should change the upstream code to honor our system settings at all times as that would just create another issue where people's kde don't settings are not honored. Closing as won't fix.
