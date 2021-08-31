From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vala_0_48: 0.48.18 -> 0.48.19, vala_0_50: 0.50.9 -> 0.50.10, vala_0_52: 0.52.4 -> 0.52.5
Date: Tue, 31 Aug 2021 04:48:39 +0000
Message-ID: <136216.r742272834@nixpkgs.nixlore.dev>
In-Reply-To: <136216@nixpkgs.nixlore.dev>
References: <136216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136216#pullrequestreview-742272834
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change LGTM. Test building some Pantheon 6 apps (with `vala_0_52`) and `xfce.xfce4-dockbarx-plugin` (with `vala_0_48`), both LGTM. Seems that nothing is using `vala_0_50` currently.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
