From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Suppress deprecation warnings on darwin
Date: Thu, 04 Nov 2021 18:32:45 +0000
Message-ID: <144623.c961311334@nixpkgs.nixlore.dev>
In-Reply-To: <144623@nixpkgs.nixlore.dev>
References: <144623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144623#issuecomment-961311334
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because x86_64-darwin is still using the old 10.12 SDK while aarch64-darwin is using a newer version.
