From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uptime-kuma-api: init at 0.9.0
Date: Sat, 28 Jan 2023 11:22:45 +0000
Message-ID: <212940.r1273906508@nixpkgs.nixlore.dev>
In-Reply-To: <212940@nixpkgs.nixlore.dev>
References: <212940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212940#pullrequestreview-1273906508
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`websocket-client` seems unnecessary (should rather use `python-socketio.optional-dependencies.client` IMHO)
