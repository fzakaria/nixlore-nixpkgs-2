From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Control Center dies on clicking "View and Customize Shortcuts"
Date: Fri, 26 Aug 2022 19:01:30 +0000
Message-ID: <188404.c1228820959@nixpkgs.nixlore.dev>
In-Reply-To: <188404@nixpkgs.nixlore.dev>
References: <188404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188404#issuecomment-1228820959
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue, you need to install GPaste through `programs.gpaste.enable` NixOS option.
