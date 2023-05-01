From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: remove cf-private alias
Date: Mon, 01 May 2023 18:03:48 +0000
Message-ID: <229314.c1530023159@nixpkgs.nixlore.dev>
In-Reply-To: <229314@nixpkgs.nixlore.dev>
References: <229314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229314#issuecomment-1530023159
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this maybe throw a warning first before turning into a hard error?

Also breaking changes are now restricted, see https://github.com/NixOS/nixpkgs/issues/223562
