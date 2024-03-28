From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Thu, 28 Mar 2024 03:15:17 +0000
Message-ID: <179323.c2024321543@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-2024321543
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also just helped people with this... ran into the same problem regarding new versions failing in a way hard for people to debug themselves. I'm leaning toward marking the minecraft client as broken. (if people explicitly need old versions, they likely need a launcher anyway, or can figure out how to un-broken it). Or at least a warning.
