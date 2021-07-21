From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse stops working when vmware guest is enabled
Date: Wed, 21 Jul 2021 00:49:33 +0000
Message-ID: <102388.c883801447@nixpkgs.nixlore.dev>
In-Reply-To: <102388@nixpkgs.nixlore.dev>
References: <102388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102388#issuecomment-883801447
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobhenkel  try the PR I just linked. My mouse problems went away when I compiled the kernel with CONFIG_PS2_VMMOUSE.
