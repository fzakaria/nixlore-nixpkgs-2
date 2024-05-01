From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-slicing: init at 0-unstable-2017-11-25
Date: Wed, 01 May 2024 11:11:08 +0000
Message-ID: <254415.r2033464579@nixpkgs.nixlore.dev>
In-Reply-To: <254415@nixpkgs.nixlore.dev>
References: <254415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254415#pullrequestreview-2033464579
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should probably use the `mpvScripts.buildLua` helper instead of `mkDerivation` directly, but otherwise looks good  :)
