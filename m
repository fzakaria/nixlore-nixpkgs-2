From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surface-control: init at 0.3.1-1
Date: Thu, 04 Feb 2021 02:07:20 +0000
Message-ID: <111690.c772969560@nixpkgs.nixlore.dev>
In-Reply-To: <111690@nixpkgs.nixlore.dev>
References: <111690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111690#issuecomment-772969560
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk Added shell completions, thanks for catching that.

Do you mind weighing in on https://github.com/NixOS/nixos-hardware/pull/227#discussion_r569026657 before this is merged? I assume the first option mentioned (getting the udev rule in the source tree of upstream) is probably the best option, but for a udev rule that will (probably) barely change, if ever?
