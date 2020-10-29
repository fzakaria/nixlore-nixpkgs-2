From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirage: 0.5.2 -> 0.6.4
Date: Thu, 29 Oct 2020 08:51:36 +0000
Message-ID: <99121.c718490886@nixpkgs.nixlore.dev>
In-Reply-To: <99121@nixpkgs.nixlore.dev>
References: <99121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99121#issuecomment-718490886
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe we can patch the path to the cache to be `.cache/mirage/$out` ? Is there a XDG_SOMETHING_DIR variable that we can set in the wrapper ?
