From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] clamav: 0.105.1 -> 1.0.0
Date: Thu, 01 Dec 2022 11:59:17 +0000
Message-ID: <203656.r1200859464@nixpkgs.nixlore.dev>
In-Reply-To: <203656@nixpkgs.nixlore.dev>
References: <203656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203656#pullrequestreview-1200859464
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Please ignore my previous comment -- I was running on a machine without `services.clamav.updater.enable = true`. Without that setting clamav fails in the same way without this update too.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
