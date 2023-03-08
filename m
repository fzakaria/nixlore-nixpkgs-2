From: "DonPavlov" <DonPavlov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-channel --update unable to fetch behind company ssl certificate mitm
Date: Wed, 08 Mar 2023 13:02:38 +0000
Message-ID: <219851.c1460119216@nixpkgs.nixlore.dev>
In-Reply-To: <219851@nixpkgs.nixlore.dev>
References: <219851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219851#issuecomment-1460119216
X-GitHub-Login: DonPavlov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i could not fix my problem by using the security.pki.certificates option. As soon as i try to add the home-manager as a nix channel it fails to update the nix channels. I can easily download the needed tar.gz file with firefox but not with nix-channel --update
