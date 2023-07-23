From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK/Qt theme not working
Date: Sun, 23 Jul 2023 04:28:56 +0000
Message-ID: <244895.c1646743384@nixpkgs.nixlore.dev>
In-Reply-To: <244895@nixpkgs.nixlore.dev>
References: <244895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244895#issuecomment-1646743384
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah qalculate-qt (and anki) are Qt 6 applications, I expect the gtk2 style not working before someone package https://github.com/trialuser02/qt6gtk2 (theming for Qt 5 should work since we have https://github.com/qt/qtstyleplugins though :upside_down_face:)
