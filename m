From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Tue, 15 Mar 2022 07:21:12 +0000
Message-ID: <164105.c1067650867@nixpkgs.nixlore.dev>
In-Reply-To: <164105@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#issuecomment-1067650867
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested this patch based on 062a0c5437b68f950b081bbfc8a699d57a4ee026 on gnome-text-editor(gtk4).

I can input Chinese using ibus-rime, but the candidate window is invisible. On gedit(gtk3), it works well.

FWIW, my environment is gnome on x11 with nvidia card.

![Screenshot from 2022-03-15 15-19-01](https://user-images.githubusercontent.com/75130626/158326458-adbfca2c-8184-422f-829e-85b13a2f4a55.png)
