From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Mon, 03 May 2021 20:35:03 +0000
Message-ID: <121594.c831517178@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-831517178
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you tried deleting ~/.local/share/Nextcloud?, I have used this exact version on 3 devices already btw.

note: I had the segfault issue on every nextcloud-client update so its nothing new, i just fixed it by deleting all the Nextcloud folders. (i think there are 3 if i remember correctly)
