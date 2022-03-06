From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] macvim: 8.2.1719 -> 8.2.3455
Date: Sun, 06 Mar 2022 05:42:19 +0000
Message-ID: <162752.c1059899708@nixpkgs.nixlore.dev>
In-Reply-To: <162752@nixpkgs.nixlore.dev>
References: <162752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162752#issuecomment-1059899708
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds for me on macOS 12.2.1 with `sandbox = relaxed`, and the `:lua`, `:ruby`, `:python3`, and `:perl` commands all function.
