From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp plugin wavelet-sharpen replaces gimp on upgrade
Date: Thu, 04 Mar 2021 07:50:13 +0000
Message-ID: <114995.c790403201@nixpkgs.nixlore.dev>
In-Reply-To: <114995@nixpkgs.nixlore.dev>
References: <114995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114995#issuecomment-790403201
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS you probably shouldn't use nix-env at all (use configuration.nix or home-manager instead) and documentation should not encourage to use it imo: https://github.com/NixOS/nixos-homepage/issues/672
