From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview4: 4.8.0 -> 4.8.1
Date: Mon, 15 Mar 2021 02:27:08 +0000
Message-ID: <114981.c799047344@nixpkgs.nixlore.dev>
In-Reply-To: <114981@nixpkgs.nixlore.dev>
References: <114981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114981#issuecomment-799047344
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there was quite a few changes not mentioned in the changelog: https://gitlab.gnome.org/GNOME/gtksourceview/-/compare/4.8.0...4.8.1

This is likely the issue https://gitlab.gnome.org/GNOME/gtksourceview/-/commit/290d2a7258540ca53b37bb4b932e86f1de43e0f2
And the fix will be similar to https://gitlab.gnome.org/GNOME/gtksourceview/-/commit/7ebe797f5443c7274ada1185841c9005a5669d06
