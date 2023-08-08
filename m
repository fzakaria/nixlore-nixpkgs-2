From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unlocking of keyring from greetd
Date: Tue, 08 Aug 2023 06:53:18 +0000
Message-ID: <246197.c1669011458@nixpkgs.nixlore.dev>
In-Reply-To: <246197@nixpkgs.nixlore.dev>
References: <246197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246197#issuecomment-1669011458
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had success with `security.pam.services.greetd.enableGnomeKeyring = true`
