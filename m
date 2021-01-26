From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Tue, 26 Jan 2021 17:22:06 +0000
Message-ID: <103138.c767697276@nixpkgs.nixlore.dev>
In-Reply-To: <103138@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#issuecomment-767697276
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, I can confirm, thanks for the heads up!

I forgot or failed the copy paste while updating to 2.2.2 on x86_64. The FOD did not fail on my computer since I had 2.2.1 with the correct hash in my nix-store. Maybe Ofborg was failing because of hash mismatch in the end.
