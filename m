From: "hftsai256" <hftsai256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 04 Aug 2025 02:23:16 +0000
Message-ID: <225743.c3148936952@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3148936952
X-GitHub-Login: hftsai256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it due to [#413591](https://github.com/NixOS/nixpkgs/pull/413591) ? Does [#427606](https://github.com/NixOS/nixpkgs/pull/427606) fix the regression?

I would consider [#427606](https://github.com/NixOS/nixpkgs/pull/427606) fixes it. I couldn't build the system at that commit, but I was able to form an overlay to introduce the fix.
