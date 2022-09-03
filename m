From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kooha update available
Date: Sat, 03 Sep 2022 00:58:09 +0000
Message-ID: <189168.c1236010017@nixpkgs.nixlore.dev>
In-Reply-To: <189168@nixpkgs.nixlore.dev>
References: <189168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189168#issuecomment-1236010017
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems [`libadwaita` > 1.2 is required now](https://github.com/SeaDve/Kooha/issues/182), but that's [still just at RC stage](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/24e143e90ec2c7c4de20a754883c37331eb7a38d/NEWS), so best to wait for 1.2 `libadwaita` release and upgrade in nixpkgs.
