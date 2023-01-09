From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Mon, 09 Jan 2023 19:05:48 +0000
Message-ID: <208363.c1376141302@nixpkgs.nixlore.dev>
In-Reply-To: <208363@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#issuecomment-1376141302
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this looks great right now. I think adding an option, as a followup to this PR, for `ENCRYPT_METHOD` and using it both here and in `pam` would be good.
