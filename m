From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Mon, 10 Apr 2023 08:31:30 +0000
Message-ID: <217060.c1501552103@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#issuecomment-1501552103
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated to 2.1.0, couldn't go up to 2.2.0 because they updated WebKit and `webkitgtk_6_0` isn't packaged.

EDIT: `webkitgtk_6_0` is now packaged and I was able to package 2.2.0 which also required a syndom update
