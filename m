From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail-gtk3: re-enable fancy plugin
Date: Tue, 02 Mar 2021 18:24:42 +0000
Message-ID: <114871.c789115019@nixpkgs.nixlore.dev>
In-Reply-To: <114871@nixpkgs.nixlore.dev>
References: <114871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114871#issuecomment-789115019
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the old libwebkitgtk that supported gtk2 was unmaintained and eventually removed from nixpkgs. The current libwebkit2gtk (packaged as `webkitgtk`) is fine.
