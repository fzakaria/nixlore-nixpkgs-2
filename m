From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs builds different on my system, compared to inside a docker container
Date: Sun, 23 Apr 2023 23:13:55 +0000
Message-ID: <227804.c1519191616@nixpkgs.nixlore.dev>
In-Reply-To: <227804@nixpkgs.nixlore.dev>
References: <227804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227804#issuecomment-1519191616
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see, the docker is running a 21.05 (!!!!) nixpkgs, this is extremely old, unsupported and EOL.

I don't really use Docker and am not interested into it, but you should probably ping the person building those images and ask for an update, this is problematic.
