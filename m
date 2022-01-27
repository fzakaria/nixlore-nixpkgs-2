From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 5.27.1 -> 5.29.1
Date: Thu, 27 Jan 2022 19:43:53 +0000
Message-ID: <154003.c1023578113@nixpkgs.nixlore.dev>
In-Reply-To: <154003@nixpkgs.nixlore.dev>
References: <154003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154003#issuecomment-1023578113
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken on Wayland so I guess those users will unfortunately have to use XWayland for now.
Hopefully Electron 17 will be fine again (my hopes for a fix to land in version 16 are low) or we'll figure out the packaging issue.
