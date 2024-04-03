From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Metasploit: msfvenom - Error: unloadable payload
Date: Wed, 03 Apr 2024 20:10:29 +0000
Message-ID: <256419.c2035492379@nixpkgs.nixlore.dev>
In-Reply-To: <256419@nixpkgs.nixlore.dev>
References: <256419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256419#issuecomment-2035492379
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After failing to recreate my issue in a VM, I found that deleting `~/.msf4` fixed it for me :thinking:
