From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Sun, 29 May 2022 22:30:45 +0000
Message-ID: <174691.c1140536682@nixpkgs.nixlore.dev>
In-Reply-To: <174691@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#issuecomment-1140536682
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a comment to explain the new parameter, and reordered the args list to place it next to `platform`.  No other changes.
