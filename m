From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life mongodb versions
Date: Mon, 30 Oct 2023 14:27:38 +0000
Message-ID: <195448.c1785337014@nixpkgs.nixlore.dev>
In-Reply-To: <195448@nixpkgs.nixlore.dev>
References: <195448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195448#issuecomment-1785337014
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here we are again, MongoDB 4.4 will go EOL in NixOS 23.11 release.
According to this post, https://community.ui.com/questions/Which-MongoDB-versions-are-supported-by-Unifi-controller/0dd633e5-85d3-44a2-ac16-6fa478b1dcfb — I don't see any hope.

Please inline the MongoDB versions 4.4 inside your expressions if you want to keep using UniFi in nixpkgs.
