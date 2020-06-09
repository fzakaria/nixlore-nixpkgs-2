From: "curro" <curro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: mount encrypted home earlier
Date: Tue, 09 Jun 2020 21:34:03 +0000
Message-ID: <89457.c641594273@nixpkgs.nixlore.dev>
In-Reply-To: <89457@nixpkgs.nixlore.dev>
References: <89457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89457#issuecomment-641594273
X-GitHub-Login: curro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is still necessary in my pam_mount setup for the user systemd session to start up correctly.  Thanks for sending as a pull request!
