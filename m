From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an option to disable imagick in NextCloud
Date: Sun, 07 Mar 2021 12:04:52 +0000
Message-ID: <115279.c792266694@nixpkgs.nixlore.dev>
In-Reply-To: <115279@nixpkgs.nixlore.dev>
References: <115279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115279#issuecomment-792266694
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, decisions based purely on a file ext is a behavior that sounds pretty broken to me :/ 

Optiobally disabling imagemagick and adjusting the config accordingly sounds reasonable to me, so feel free to file a PR. You can ping me for a review or if you need assistance with modifying the module :)
