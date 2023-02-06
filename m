From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nushell0_75: init at 0.75.0
Date: Mon, 06 Feb 2023 14:34:15 +0000
Message-ID: <214904.c1419180990@nixpkgs.nixlore.dev>
In-Reply-To: <214904@nixpkgs.nixlore.dev>
References: <214904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214904#issuecomment-1419180990
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does nushell support multiple versions? If not, I am unsure why nixpkgs should.

> This project has reached a minimum-viable-product level of quality. Many people use it as their daily driver, but it may be unstable for some commands. Nu's design is subject to change as it matures.

If you need this newer version on 22.11, why not just overrideAttrs in your configurations?
