From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable PHY_ROCKCHIP_PCIE and PCIE_ROCKCHIP_HOST
Date: Fri, 11 Jun 2021 17:57:38 +0000
Message-ID: <126615.c859747540@nixpkgs.nixlore.dev>
In-Reply-To: <126615@nixpkgs.nixlore.dev>
References: <126615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126615#issuecomment-859747540
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was made aware of this recently:

 - https://patchwork.kernel.org/project/linux-rockchip/patch/20210608080409.1729276-1-javierm@redhat.com/

Try applying this patch and still use the modules. It's unclear to me whether it would help the specific issue you are facing or not.
