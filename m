From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 26 Aug 2021 17:47:16 +0000
Message-ID: <102547.c906614680@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-906614680
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.3.34 is out: #135819
This should fix the issues with devices not showing up, also it adds bidirectional FastStream support for bluetooth headsets so sound quality should no be a bit better when the microphone is used (if the headset supports that codec at least).
