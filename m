From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python310Packages.traitlets:_cleanup_dependenci?= =?utf-8?q?es,_change_homepage_to=E2=80=A6?=
Date: Thu, 29 Jun 2023 13:22:33 +0000
Message-ID: <240412.c1613176211@nixpkgs.nixlore.dev>
In-Reply-To: <240412@nixpkgs.nixlore.dev>
References: <240412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240412#issuecomment-1613176211
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many rebuilds of home-assistant-component-tests again, so I think we can keep targeting master here.

~750 home-assistant outputs, ~2300 jobs in total. Means this still requires 1600 rebuilds outside of home-assistant.
