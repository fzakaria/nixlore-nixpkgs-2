From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayland: 1.19.0 -> 1.20.0
Date: Sat, 11 Dec 2021 13:33:33 +0000
Message-ID: <148588.c991645954@nixpkgs.nixlore.dev>
In-Reply-To: <148588@nixpkgs.nixlore.dev>
References: <148588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148588#issuecomment-991645954
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test sway

The Sway test passes now but there might be a few additional regressions (that we'll likely have to catch and fix later as this causes too many rebuilds to test - feel free to ping me if you notice some).
