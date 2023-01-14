From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddev: init at 1.21.4
Date: Sat, 14 Jan 2023 11:50:21 +0000
Message-ID: <210579.c1382721136@nixpkgs.nixlore.dev>
In-Reply-To: <210579@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579#issuecomment-1382721136
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Since ddev rely on Docker, I believe you should add it as a dependency, or else it won't work at all.
