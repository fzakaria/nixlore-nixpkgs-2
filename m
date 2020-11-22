From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge staging-20.03 into release-20.03
Date: Sun, 22 Nov 2020 08:10:36 +0000
Message-ID: <104362.c731713589@nixpkgs.nixlore.dev>
In-Reply-To: <104362@nixpkgs.nixlore.dev>
References: <104362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104362#issuecomment-731713589
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The metrics job fails without exactly pointing to the source of the problem... but I don't think the job will block any channel.  It's certainly not included in the main channel's tested job: https://hydra.nixos.org/job/nixos/release-20.03/tested#tabs-constituents
