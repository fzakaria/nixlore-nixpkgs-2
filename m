From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 02:17:16 +0000
Message-ID: <108262.c753557267@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753557267
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something was written to the `nextcloud` log, which I assume would be written somewhere under `/var/lib/nextcloud`. @Thunderbottom can you please take a look and see?
