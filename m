From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Wed, 23 Mar 2022 02:32:39 +0000
Message-ID: <165125.c1075852635@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1075852635
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree there's no way the PR I mentioned can help. The reason I'm trying to find alternative explanations is that I also see a `pipewire-pulse[1982]: pw.conf: execvp error 'pactl': No such file or directory` message but not the "failed to create context" one, and PipeWire works fine here.
