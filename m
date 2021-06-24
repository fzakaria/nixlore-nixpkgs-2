From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: generate TOML config via formats
Date: Thu, 24 Jun 2021 22:32:47 +0000
Message-ID: <126247.r692276645@nixpkgs.nixlore.dev>
In-Reply-To: <126247@nixpkgs.nixlore.dev>
References: <126247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126247#pullrequestreview-692276645
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine now. I have never used the `.config` option but both that and the new `.settings` option seem to work fine.

I guess a warning should be shown if the `.config` option is set?
