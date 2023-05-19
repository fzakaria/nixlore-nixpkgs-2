From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.google-auth: 2.17.3 -> 2.18.1
Date: Fri, 19 May 2023 06:03:23 +0000
Message-ID: <232663.c1554053765@nixpkgs.nixlore.dev>
In-Reply-To: <232663@nixpkgs.nixlore.dev>
References: <232663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232663#issuecomment-1554053765
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The impact certainly seems like a few hundred broken builds.  (transitive ones, summed over Hydra's platforms)

/cc ZHF #230712
