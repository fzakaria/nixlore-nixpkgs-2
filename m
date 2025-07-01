From: "jacekkow" <jacekkow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong NVM checksum for I219-V ethernet controller
Date: Tue, 01 Jul 2025 09:22:32 +0000
Message-ID: <202067.c3022927608@nixpkgs.nixlore.dev>
In-Reply-To: <202067@nixpkgs.nixlore.dev>
References: <202067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202067#issuecomment-3022927608
X-GitHub-Login: jacekkow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two patches coming (hopefully) to the mainline that should fix it:
https://patchwork.ozlabs.org/project/intel-wired-lan/patch/22c8ffce-a0f4-4780-b722-492487d58b88@jacekk.info/
https://patchwork.ozlabs.org/project/intel-wired-lan/patch/28347e4f-c6a7-4194-8a80-34508891c8ec@jacekk.info/

Could you test those?
