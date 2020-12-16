From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Wed, 16 Dec 2020 12:22:58 +0000
Message-ID: <106858.c746209548@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-746209548
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (The reason it took a day is that changing systemd forces hundreds of packages used in the test’s closure to be rebuilt in each iteration, including spidermonkey(?!!).)

Here you go: :laughing: 
![systemd-spidermonkey](https://user-images.githubusercontent.com/183879/102348157-bee69880-3fa1-11eb-968f-1890a348e53d.png)
