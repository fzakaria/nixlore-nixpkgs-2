From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapper-timeline.timer not started after reboot
Date: Thu, 16 Sep 2021 14:31:09 +0000
Message-ID: <136570.c920955814@nixpkgs.nixlore.dev>
In-Reply-To: <136570@nixpkgs.nixlore.dev>
References: <136570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136570#issuecomment-920955814
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#136925 correctly starts snapper-timeline.timer after a (manual) reboot. The new snapshotOnBoot option is working as well. Reboot after a system upgrade has not been testet yet.
