From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Wed, 13 Jan 2021 15:48:13 +0000
Message-ID: <109146.c759536060@nixpkgs.nixlore.dev>
In-Reply-To: <109146@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#issuecomment-759536060
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, did so! Thanks for clarifiying the difference between platforms and broken. I believe that this convention is not followed by most other SDL games in nixpkgs. Do you think that it's worthwhile to go through these and generalize platforms to unix but mark as broken on darwin?
