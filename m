From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fix application icon path
Date: Tue, 16 May 2023 17:54:48 +0000
Message-ID: <226903.c1550117850@nixpkgs.nixlore.dev>
In-Reply-To: <226903@nixpkgs.nixlore.dev>
References: <226903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226903#issuecomment-1550117850
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot reproduce the issue anymore.

I can still reproduce it, could you please verify that your current icon theme does not include an icon for `teams` because in that case, you would see the icon provided by your theme and not the default icon.
