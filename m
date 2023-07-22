From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various packages: pin boost179
Date: Sat, 22 Jul 2023 15:13:38 +0000
Message-ID: <244831.c1646604633@nixpkgs.nixlore.dev>
In-Reply-To: <244831@nixpkgs.nixlore.dev>
References: <244831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244831#issuecomment-1646604633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  So to clean up the newly-failing list on Hydra, I pushed a commit where I fixed and tested the `miopen*` builds and omitted the `opendungeons` change for now.
