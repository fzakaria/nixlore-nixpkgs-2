From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-notify_push fails to start
Date: Wed, 03 Jan 2024 00:55:41 +0000
Message-ID: <244712.c1874735393@nixpkgs.nixlore.dev>
In-Reply-To: <244712@nixpkgs.nixlore.dev>
References: <244712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244712#issuecomment-1874735393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely an issue in your nginx configuration which maybe changes some headers or so. AFAIK I am using the standard module options for this part of nextcloud and it works for me.
