From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] thunderbird, thunderbird-bin: 68.10.0 -> 78.0 [High security fixes]
Date: Sat, 01 Aug 2020 16:09:51 +0000
Message-ID: <93227.c667553538@nixpkgs.nixlore.dev>
In-Reply-To: <93227@nixpkgs.nixlore.dev>
References: <93227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93227#issuecomment-667553538
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't been brave enough to start that enigmail migration wizard.

I have and it didn't work. Exported my private key and it's a 2048 bit RSA key, 260kB in size, I get an error when trying to import it manually. 

Specifically I'm running into https://bugzilla.mozilla.org/show_bug.cgi?id=1654894.
