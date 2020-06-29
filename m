From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_testing_bcachefs: 5.3 -> 5.7
Date: Mon, 29 Jun 2020 23:53:51 +0000
Message-ID: <91749.c651429052@nixpkgs.nixlore.dev>
In-Reply-To: <91749@nixpkgs.nixlore.dev>
References: <91749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91749#issuecomment-651429052
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the test may be messed up, as this `BCH_IOCTL_DEV_USAGE ioctl error: Inappropriate ioctl for device` always happens for some reason, it's probably a bcachefs issue not a implement issue on my end
