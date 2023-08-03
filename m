From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piper-tts: 0.0.2 -> 1.2.0
Date: Thu, 03 Aug 2023 01:09:21 +0000
Message-ID: <246856.c1663156903@nixpkgs.nixlore.dev>
In-Reply-To: <246856@nixpkgs.nixlore.dev>
References: <246856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246856#issuecomment-1663156903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ./result/bin/piper --model ~/Downloads/en_US-ryan-high.onnx --config ~/Downloads/en_US-ryan-high.onnx.json
[2023-08-03 03:08:06.706] [piper] [info] Loaded voice in 0.22143574 second(s)
[2023-08-03 03:08:06.707] [piper] [info] Initialized piper
[2023-08-03 03:08:06.707] [piper] [info] Output directory: /home/hexa/git/nixos/master/.
Hello World
./1691024892501193333.wav
[2023-08-03 03:08:12.629] [piper] [info] Real-time factor: 0.1459971509503265 (infer=0.113566582 sec, audio=0.7778684807256235 sec)
```
