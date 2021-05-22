From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: possible bug in jitsi-meet (missing countries-enGB.json file)
Date: Sat, 22 May 2021 11:01:40 +0000
Message-ID: <123903.c846391823@nixpkgs.nixlore.dev>
In-Reply-To: <123903@nixpkgs.nixlore.dev>
References: <123903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123903#issuecomment-846391823
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree the videobridge isn't reachable but I don't think there necesarrily is a connection to the nginx log messages. I have definitely had the error state you described before after updates, and restarting prosody and 'ji'*' helped every time.
