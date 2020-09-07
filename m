From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam does not run anymore
Date: Mon, 07 Sep 2020 22:18:38 +0000
Message-ID: <97234.c688526394@nixpkgs.nixlore.dev>
In-Reply-To: <97234@nixpkgs.nixlore.dev>
References: <97234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97234#issuecomment-688526394
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu It was created when I started using NixOS in version 19.03 over a year ago and worked flawlessly until that commit. I'm not sure if it has something to do with the files in my homedir. As a test, I moved ~/.steam to ~/_.steam and ~/.local/share/Steam to ~/.local/share/_Steam but got the same result. And as soon as I boot to my old generation, steam works fine again.

Can you maybe tell me how I build a VM from my current config?
**edit**
Found it out. Investigating now...
