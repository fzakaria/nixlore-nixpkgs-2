From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd stage 1 testing backdoor
Date: Thu, 09 Nov 2023 21:55:08 +0000
Message-ID: <256226.c1804743951@nixpkgs.nixlore.dev>
In-Reply-To: <256226@nixpkgs.nixlore.dev>
References: <256226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256226#issuecomment-1804743951
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test systemd-initrd-modprobe systemd-initrd-networkd-ssh systemd-initrd-networkd systemd-initrd-simple

@RaitoBezarius There are no new tests; just changes to existing ones. But I'll add a note to the release notes.
