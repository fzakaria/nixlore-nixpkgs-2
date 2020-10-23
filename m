From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8822ce: init at v5.9.0.3b
Date: Fri, 23 Oct 2020 12:14:58 +0000
Message-ID: <101317.c715305327@nixpkgs.nixlore.dev>
In-Reply-To: <101317@nixpkgs.nixlore.dev>
References: <101317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101317#issuecomment-715305327
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For instance: is there a way to limit it to the known-buildable kernels?

2 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.rtl8822ce linuxPackages_hardkernel_latest.rtl8822ce

8 packages failed to build:
linuxPackages_5_8.rtl8822ce linuxPackages_5_9.rtl8822ce linuxPackages_latest-libre.rtl8822ce linuxPackages_latest_hardened.rtl8822ce linuxPackages_latest_xen_dom0.rtl8822ce linuxPackages_latest_xen_dom0_hardened.rtl8822ce linuxPackages_testing_bcachefs.rtl8822ce linuxPackages_zen.rtl8822ce

9 packages built:
linuxPackages-libre.rtl8822ce linuxPackages.rtl8822ce linuxPackages_4_14.rtl8822ce linuxPackages_4_19.rtl8822ce linuxPackages_4_4.rtl8822ce linuxPackages_4_9.rtl8822ce linuxPackages_hardened.rtl8822ce linuxPackages_xen_dom0.rtl8822ce linuxPackages_xen_dom0_hardened.rtl8822ce
