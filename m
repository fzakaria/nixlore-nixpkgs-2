From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix reproducibility of dbus interface xml
Date: Thu, 12 May 2022 14:01:19 +0000
Message-ID: <172675.c1125033821@nixpkgs.nixlore.dev>
In-Reply-To: <172675@nixpkgs.nixlore.dev>
References: <172675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172675#issuecomment-1125033821
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually try to communicate with upstream to backport changes to the `systemd-stable` repository for these kind of things; as we try to keep the package as vanilla as possible as it reduces our maintenance burden.
