From: "celestefox" <celestefox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 30 Apr 2021 17:03:35 +0000
Message-ID: <102547.c830232903@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-830232903
X-GitHub-Login: celestefox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My experience so far: The details on how to get low latency PulseAudio just broke pipewire-pulse for me? Just lots of operation not supported errors. Commenting that out seems to have gotten everything working pulse-side, though. I also have qjqackctl working, including its patchbay, but I can't get either Carla or Catia to work.
