From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-sharing: init at 0.2.2
Date: Mon, 09 Oct 2023 13:53:33 +0000
Message-ID: <259976.c1753060255@nixpkgs.nixlore.dev>
In-Reply-To: <259976@nixpkgs.nixlore.dev>
References: <259976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259976#issuecomment-1753060255
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It still doesn't work for me. It says No audio sink found.

True. Dependency pulsesrc was missing. Now you can test again if you want to.
