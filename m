From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insync don't open again after config and close
Date: Sat, 26 Aug 2023 10:17:35 +0000
Message-ID: <244813.c1694250582@nixpkgs.nixlore.dev>
In-Reply-To: <244813@nixpkgs.nixlore.dev>
References: <244813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244813#issuecomment-1694250582
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have fixed these reported problems in #251565:

- When I close the Insync window and try to start it again, it does nothing
- If I execute any command from the console, I get this message: Insync doesn't seem to be running. Start it first.
