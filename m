From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: fix audio driver loading
Date: Sat, 28 Aug 2021 23:08:59 +0000
Message-ID: <136048.c907701021@nixpkgs.nixlore.dev>
In-Reply-To: <136048@nixpkgs.nixlore.dev>
References: <136048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136048#issuecomment-907701021
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making a PR of this!

I tested this out using the pulseaudio backend, and it works. Have not checked the ALSA backend. 

I think this will close  #133341, #123851.
