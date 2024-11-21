From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 21 Nov 2024 10:50:59 +0000
Message-ID: <225743.c2490781712@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2490781712
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pach! I've been plagued by random kernel panics for a while , this hopefully fixes it :-)

As for the "disable pipewire camera support", I turned off "media.webrtc.camera.allow-pipewire" in about:config, and it entirely broke all webcams. Am I toggling the wrong setting?
