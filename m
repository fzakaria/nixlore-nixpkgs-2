From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/binfmt: fix extension for Windows binaries
Date: Thu, 09 Mar 2023 06:20:33 +0000
Message-ID: <220278.c1461359633@nixpkgs.nixlore.dev>
In-Reply-To: <220278@nixpkgs.nixlore.dev>
References: <220278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220278#issuecomment-1461359633
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a better idea to match on PE magic anyway.
