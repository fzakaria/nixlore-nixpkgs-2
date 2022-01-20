From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Thu, 20 Jan 2022 12:19:32 +0000
Message-ID: <155669.c1017439929@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#issuecomment-1017439929
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally I feel indifferent to this function... but I do have one request: Please add documentation stating what overlays are and how they often achieve the same result. I find a large number of PRs which add a `package` option only exist because the author isn't familiar with overlays.
