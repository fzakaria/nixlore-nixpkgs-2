From: "lcuevastodoit" <lcuevastodoit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mlt glaxnimate missing from Kdenlive
Date: Sat, 24 Jun 2023 02:04:42 +0000
Message-ID: <209923.c1605232808@nixpkgs.nixlore.dev>
In-Reply-To: <209923@nixpkgs.nixlore.dev>
References: <209923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209923#issuecomment-1605232808
X-GitHub-Login: lcuevastodoit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW on Ubuntu Jammy 22.04
You can install mediainfo like this using apt
`sudo apt install mediainfo`
You can install glaxnimate via snap using snap at the same time
`snap install glaxnimate`
And always you can have the kdenlive ppa optional
sudo add-apt-repository ppa:kdenlive/kdenlive-stable -y
