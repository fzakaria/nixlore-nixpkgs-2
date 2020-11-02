From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Mon, 02 Nov 2020 19:57:49 +0000
Message-ID: <102503.c720691489@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-720691489
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly is the reMarkable architecture? It is Linux and Arm, does it have a custom libc or something? I would rather GCC from source for this than bundle their pre-built stuff. I know we do just that for Android, but I wish we didn't there, too (#38411).
