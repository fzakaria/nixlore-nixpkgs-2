From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkexec crashes when used in FHS environment
Date: Thu, 08 Dec 2022 12:58:24 +0000
Message-ID: <205082.c1342695610@nixpkgs.nixlore.dev>
In-Reply-To: <205082@nixpkgs.nixlore.dev>
References: <205082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205082#issuecomment-1342695610
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you see any assertion errors when you run VSCode in console? Or further down the journal?

Do you use a desktop environment or something custom? If the latter, do you have `security.polkit.enable = true;` in your NixOS configuration?
