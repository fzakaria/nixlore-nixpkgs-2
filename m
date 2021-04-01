From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] chromium: 89.0.4389.90 -> 89.0.4389.114
Date: Thu, 01 Apr 2021 19:26:35 +0000
Message-ID: <118246.c812121940@nixpkgs.nixlore.dev>
In-Reply-To: <118246@nixpkgs.nixlore.dev>
References: <118246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118246#issuecomment-812121940
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate but `error: unexpected end-of-file` is hopefully due to disk-space or inode limits (e.g. an issue when building with /tmp on tmpfs, IIRC). Anyway, huge thanks for trying to build it.
