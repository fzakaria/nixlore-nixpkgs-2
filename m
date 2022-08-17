From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Wed, 17 Aug 2022 23:05:50 +0000
Message-ID: <186692.c1218600039@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1218600039
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg the patch has changed the way it handles alsa. So there are alsa changes in this PR that could have caused this, even if subtle.
