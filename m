From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: fix units starting with dash not being able to reload
Date: Sat, 13 Aug 2022 22:19:57 +0000
Message-ID: <186503.r1072001049@nixpkgs.nixlore.dev>
In-Reply-To: <186503@nixpkgs.nixlore.dev>
References: <186503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186503#pullrequestreview-1072001049
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good, but could you add a regression test to switchTest so that this won't happen again?
