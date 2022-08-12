From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jitsi: update
Date: Fri, 12 Aug 2022 13:23:05 +0000
Message-ID: <185033.c1213105702@nixpkgs.nixlore.dev>
In-Reply-To: <185033@nixpkgs.nixlore.dev>
References: <185033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185033#issuecomment-1213105702
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were new releases yesterday (thanks for the notice, @cleeyv). I updated the branch to now refer to those versions.
The update script for jitsi-videobridge was broken again for this update, so I switched from numeric sort to version sort, which should hopefully continue working in the future.
