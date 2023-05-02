From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 02 May 2023 16:14:42 +0000
Message-ID: <224927.c1531750651@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1531750651
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela - Would you like time to look at jaxlib further or pin to 11_7?

@jyp @abbradar @cdepillabout - we would like to bump cudaPackages to 11.8, but tensorflow-gpu is failing. Could you please have a look at the build logs above? Perhaps there's an easy fix. Alternatively, you can pin to 11_7 when we update.

Are there any other failing packages we need to address before merging?
