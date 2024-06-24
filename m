From: "Granitosaurus" <Granitosaurus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: httptoolkit
Date: Mon, 24 Jun 2024 06:50:24 +0000
Message-ID: <260213.c2185741435@nixpkgs.nixlore.dev>
In-Reply-To: <260213@nixpkgs.nixlore.dev>
References: <260213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260213#issuecomment-2185741435
X-GitHub-Login: Granitosaurus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anyone needs to run this on nix the appimage provided by HttpToolkit works pretty well on nix with no extra dependencies. See [the releases section](https://github.com/httptoolkit/httptoolkit-desktop/releases) and then `$ appimage-run HttpToolkit-1.17.2.AppImage`

Would still be great to have this as a nix package though.
