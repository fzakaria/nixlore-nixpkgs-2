From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unbased paranoid thoughts about packages being fetched over HTTP
Date: Sat, 22 Jan 2022 11:18:08 +0000
Message-ID: <156157.c1019192632@nixpkgs.nixlore.dev>
In-Reply-To: <156157@nixpkgs.nixlore.dev>
References: <156157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156157#issuecomment-1019192632
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And by the way the firmware (it's not code to run on the main CPU, and BT firmware security is a joke even without MITM anyway) in question seems to be served by an Akamai server not provided with an SSL certificate for download.windowsupdate.com anyway.

(And hash needs to match observations from multiple points for an update commit to reach the channel)
