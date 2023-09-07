From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: not sure how to set capabilities since it uses bubblewrap
Date: Thu, 07 Sep 2023 23:48:06 +0000
Message-ID: <208936.c1710895582@nixpkgs.nixlore.dev>
In-Reply-To: <208936@nixpkgs.nixlore.dev>
References: <208936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208936#issuecomment-1710895582
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @colemickens pointed out, there is already a module option to set the proper capability on the gamescope binary correctly, at least on NixOS. Not sure what can be done on other distros.
