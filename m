From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Thu, 21 Jul 2022 04:40:40 +0000
Message-ID: <181788.c1191030733@nixpkgs.nixlore.dev>
In-Reply-To: <181788@nixpkgs.nixlore.dev>
References: <181788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181788#issuecomment-1191030733
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally figured out how to launch from a VT, probably useful information for others. Opened an issue to request to make the behavior automatic: Plagman/gamescope#560

Rebased to resolve conflicts and removed the commit on stb since it looks like someone recently fixed that in a nicer way.
