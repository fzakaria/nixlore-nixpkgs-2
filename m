From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xygrib: Fix build on darwin
Date: Sun, 29 Nov 2020 14:05:49 +0000
Message-ID: <105338.r540483110@nixpkgs.nixlore.dev>
In-Reply-To: <105338@nixpkgs.nixlore.dev>
References: <105338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105338#pullrequestreview-540483110
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Runs, but icons are not displayed. You might want to add `qtsvg` to QT_PLUGIN_PATH.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
