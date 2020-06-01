From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda builder ignores deprecated modules
Date: Mon, 01 Jun 2020 12:02:22 +0000
Message-ID: <89287.c636817773@nixpkgs.nixlore.dev>
In-Reply-To: <89287@nixpkgs.nixlore.dev>
References: <89287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89287#issuecomment-636817773
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, this is fine. Your documentation clearly states that an `Everything.agda` file is the default way to build something, following common Agda conventions. If that doesn't include certain files then it's primarily an upstream issue.
