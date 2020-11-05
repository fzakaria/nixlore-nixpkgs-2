From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: add auto-updater script
Date: Thu, 05 Nov 2020 14:05:47 +0000
Message-ID: <102694.c722399086@nixpkgs.nixlore.dev>
In-Reply-To: <102694@nixpkgs.nixlore.dev>
References: <102694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102694#issuecomment-722399086
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut r-ryantm uses passthru.updateScript so this change is likely to help it. It would have likely failed before because of multiple hashes being present.

@doronbehar r-ryantm updates unfree things
