From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs/pantheon: small cleanup
Date: Tue, 21 Dec 2021 03:02:17 +0000
Message-ID: <151501.c998429940@nixpkgs.nixlore.dev>
In-Reply-To: <151501@nixpkgs.nixlore.dev>
References: <151501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151501#issuecomment-998429940
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately elementary-redacted-script is still needed because of https://github.com/elementary/gala/blob/1a02f2ece14c61cb74d556698331de7ce6e96d0f/src/ScreenshotManager.vala#L202-L204
