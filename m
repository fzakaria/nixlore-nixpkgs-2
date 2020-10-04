From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Sun, 04 Oct 2020 01:33:06 +0000
Message-ID: <99345.c703186177@nixpkgs.nixlore.dev>
In-Reply-To: <99345@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#issuecomment-703186177
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick question, now that we don't have ancient gstreamer in top-level could we move everything out of `gst_all_1`?

Just for clarification, I think this should be done in a separate PR independent from version upgrades (and I don't have the bandwidth for it).
