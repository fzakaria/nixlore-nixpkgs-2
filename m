From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvirt: 7.0.0 -> 7.7.0
Date: Fri, 03 Sep 2021 19:10:08 +0000
Message-ID: <130805.c912752389@nixpkgs.nixlore.dev>
In-Reply-To: <130805@nixpkgs.nixlore.dev>
References: <130805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130805#issuecomment-912752389
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What still needs to be done to get this merged?
I had a problem with libvirt 7.0.0, where it would pass deprecated command line options to qemu, leading to an error when starting a VM. Updating libvirt fixed that.
