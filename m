From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: separate dmenu from x11Support
Date: Wed, 25 Nov 2020 10:45:12 +0000
Message-ID: <104262.c733627192@nixpkgs.nixlore.dev>
In-Reply-To: <104262@nixpkgs.nixlore.dev>
References: <104262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104262#issuecomment-733627192
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remove xdotool from x11Support as well, which is only needed by dmenu plugin.
