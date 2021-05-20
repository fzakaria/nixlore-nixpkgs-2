From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 Feature Freeze
Date: Thu, 20 May 2021 09:26:33 +0000
Message-ID: <121972.c844907554@nixpkgs.nixlore.dev>
In-Reply-To: <121972@nixpkgs.nixlore.dev>
References: <121972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121972#issuecomment-844907554
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I wanted to notify that bluetooth headsets are harder and harder to use (at least on my computer) since 20.09 (just created a bug report [there](https://github.com/NixOS/nixpkgs/issues/123784)): I need to kill pulseaudio & restart applications to be able to switch to bluetooth, audio is muted by default, and since more recently I can't anymore use high fidelity bluetooth output (I'm stuck with the low quality sound+microphone mode). I'm not sure if I'm the only one experiencing such troubles, but I'm thinking that it could be great to fix bluetooth issues before releasing 21.05.

-- EDIT --
Also, I ear more and more about pipewire to replace pulseaudio: is it considered stable enough to use? When will it officially replace pulseaudio?
