From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Sat, 19 Feb 2022 23:46:12 +0000
Message-ID: <160951.c1046125687@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1046125687
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemdSupport is usually about removing a dependency on systemd.  I don't think the option provides any value in this case, and every option requires maintenance.
