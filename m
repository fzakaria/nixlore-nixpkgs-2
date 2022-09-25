From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22-05] octoprint: 1.8.1 -> 1.8.3
Date: Sun, 25 Sep 2022 12:06:47 +0000
Message-ID: <192858.c1257180364@nixpkgs.nixlore.dev>
In-Reply-To: <192858@nixpkgs.nixlore.dev>
References: <192858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192858#issuecomment-1257180364
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't we leave it? This isn't present in current `master` and needs to only be applied to the [22-05] release (due to the old `Flask-Limiter` version)
