From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop takes 30s to show the main window with pipewire
Date: Mon, 28 Jun 2021 17:39:58 +0000
Message-ID: <128514.c869881692@nixpkgs.nixlore.dev>
In-Reply-To: <128514@nixpkgs.nixlore.dev>
References: <128514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128514#issuecomment-869881692
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried pulseaudio without pipewire, and the issue is gone. So it is clearly related to pipewire's pulse emulation. I just updated the title and description.
