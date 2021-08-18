From: "SrTobi" <SrTobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement GRUB_SAVEDEFAULT and GRUB_DEFAULT=saved options
Date: Wed, 18 Aug 2021 08:51:39 +0000
Message-ID: <108206.c900939146@nixpkgs.nixlore.dev>
In-Reply-To: <108206@nixpkgs.nixlore.dev>
References: <108206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108206#issuecomment-900939146
X-GitHub-Login: SrTobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frogamic this feature has been implemented and is now available in the unstable version. you can activate it by settings `boot.loader.grub.default = "saved"`. I think this issue can be closed
