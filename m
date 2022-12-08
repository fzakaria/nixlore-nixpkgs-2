From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkexec crashes when used in FHS environment
Date: Thu, 08 Dec 2022 18:43:43 +0000
Message-ID: <205082.c1343176416@nixpkgs.nixlore.dev>
In-Reply-To: <205082@nixpkgs.nixlore.dev>
References: <205082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205082#issuecomment-1343176416
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you see any assertion errors when you run VSCode in console? Or further down the journal?

both no.
> Do you use a desktop environment or something custom? If the latter, do you have security.polkit.enable = true; in your NixOS configuration?

I use GNOME, and I do have security.polkit.enable set to true, I remember setting it to true as well to try and fix this, but it didn't work.
