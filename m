From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 25 Sep 2020 16:17:07 +0000
Message-ID: <98316.c699020879@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-699020879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to check what @jtojnar thought about [NixOS/nixpkgs/projects/30#card-45843182](https://github.com/NixOS/nixpkgs/projects/30#card-45843182).

Along with https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/202#note_919361, I think it would be best to split the `gnome-session-ctl` into a separate package – it looks reasonably self-contained.

![graph](https://user-images.githubusercontent.com/705123/94291012-4dc3b600-ff5b-11ea-8234-ef171d46f75c.png)
