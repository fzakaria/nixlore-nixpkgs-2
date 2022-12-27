From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: 0.0.1 -> 0.0.3
Date: Tue, 27 Dec 2022 16:33:43 +0000
Message-ID: <207045.c1366031525@nixpkgs.nixlore.dev>
In-Reply-To: <207045@nixpkgs.nixlore.dev>
References: <207045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207045#issuecomment-1366031525
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the only user is Pipewire so if it was up to me I would probably just backport this PR. This is all very new code so chances that this breaks someone's setup is low.
