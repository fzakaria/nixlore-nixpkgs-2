From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: add wrapGAppsHook fixing open/save GUI
Date: Sat, 27 Nov 2021 23:46:26 +0000
Message-ID: <147592.c980807435@nixpkgs.nixlore.dev>
In-Reply-To: <147592@nixpkgs.nixlore.dev>
References: <147592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147592#issuecomment-980807435
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly happened when wireshark crashed? I may be wrong (since I'm not very much into QT and GTK internals), but adding `wrapGAppsHook` to a QT program seems odd to me (cc @jtojnar )
