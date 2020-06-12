From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epkowa recognizes GT-F720 USB scanner only as root
Date: Fri, 12 Jun 2020 15:30:10 +0000
Message-ID: <90184.c643336155@nixpkgs.nixlore.dev>
In-Reply-To: <90184@nixpkgs.nixlore.dev>
References: <90184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90184#issuecomment-643336155
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variable is normally set by /etc/profile. Could it be that you are using an unusual shell that does not source /etc/profile ?
