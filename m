From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen sharing does not work on kde wayland + pipewire
Date: Sun, 28 Nov 2021 14:48:11 +0000
Message-ID: <145174.c981098174@nixpkgs.nixlore.dev>
In-Reply-To: <145174@nixpkgs.nixlore.dev>
References: <145174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145174#issuecomment-981098174
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>
```
nix build nixpkgs#xdg-desktop-portal-kde
ls result/share/xdg-desktop-portal-kde/qml/                   
AppChooserDialog.qml  UserInfoDialog.qml
```
Semms like whatever qml is needed for screencast is not included

</del>

Nope that is normal
