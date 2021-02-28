From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: console.earlySetup does not build
Date: Sun, 28 Feb 2021 21:47:03 +0000
Message-ID: <114698.c787529004@nixpkgs.nixlore.dev>
In-Reply-To: <114698@nixpkgs.nixlore.dev>
References: <114698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114698#issuecomment-787529004
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is doing `console.font = "ter-v32b";` undesirable in your use case? I think that's the expected way to set `console.font`.
