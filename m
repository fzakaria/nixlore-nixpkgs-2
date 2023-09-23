From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build rustdesk with Flutter GUI
Date: Sat, 23 Sep 2023 17:12:24 +0000
Message-ID: <211751.c1732367372@nixpkgs.nixlore.dev>
In-Reply-To: <211751@nixpkgs.nixlore.dev>
References: <211751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211751#issuecomment-1732367372
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dr460nf1r3 Unfortunately, it's not built with flutter.

I could not get `flutter.buildFlutterApplication` to work (as explained in the PR). I opted to update the sciter and leave the flutter build for when I have more time. If anyone wants to pick this up, feel free to do so, I probably won't have time to look at it until late November.
