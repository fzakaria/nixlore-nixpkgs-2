From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix reproducibility of dbus interface xml
Date: Thu, 12 May 2022 14:19:21 +0000
Message-ID: <172675.c1125054907@nixpkgs.nixlore.dev>
In-Reply-To: <172675@nixpkgs.nixlore.dev>
References: <172675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172675#issuecomment-1125054907
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cherry-picked the change to systemd-stable.  If it gets merged I'll revert this PR and bump our `src` https://github.com/systemd/systemd-stable/pull/195
