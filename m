From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersion.nix_2_3: Remove
Date: Tue, 24 Oct 2023 14:04:35 +0000
Message-ID: <204371.c1777284051@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371#issuecomment-1777284051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is.  The place would most likely be https://github.com/NixOS/nixos-org-configurations/issues but I believe that right now the more pressing matters are like reducing storage size, which goes against this.  Though perhaps we could afford worse compression ratio once we start expiring some older paths: https://github.com/NixOS/nixos-org-configurations/issues/282
