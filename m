From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Sun, 20 Feb 2022 20:36:51 +0000
Message-ID: <160951.c1046316139@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1046316139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemdSupport is usually about removing a dependency on systemd. I don't think the option provides any value in this case, and every option requires maintenance.

Okay.  I have removed the systemdSupport part of the patch and updated the title.
