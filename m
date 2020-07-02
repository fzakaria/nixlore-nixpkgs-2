From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a2jmidid: fix compilation on aarch64-linux
Date: Thu, 02 Jul 2020 05:32:29 +0000
Message-ID: <91920.c652792568@nixpkgs.nixlore.dev>
In-Reply-To: <91920@nixpkgs.nixlore.dev>
References: <91920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91920#issuecomment-652792568
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

yes, you need an ALSA sequencer (MIDI) device for this program to work, which is precisely what the error message tells you. 

Thanks for the review!
