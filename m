From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanagerapplet: 1.18.0 -> 1.20.0
Date: Mon, 08 Mar 2021 13:48:04 +0000
Message-ID: <115415.c792767662@nixpkgs.nixlore.dev>
In-Reply-To: <115415@nixpkgs.nixlore.dev>
References: <115415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115415#issuecomment-792767662
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The need for `glib` and `mobile-broadband-provider-info` was dropped in 50438bd5b1589dfd3a4dfa407b81441ed42fc8c7. I think gpl2Only is correct here.
