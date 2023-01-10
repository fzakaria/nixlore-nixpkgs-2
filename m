From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frei0r: Not all plugins are installed
Date: Tue, 10 Jan 2023 08:39:42 +0000
Message-ID: <169321.c1376907684@nixpkgs.nixlore.dev>
In-Reply-To: <169321@nixpkgs.nixlore.dev>
References: <169321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169321#issuecomment-1376907684
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on this, I packaged gavl and bigsh0t and all frei0r plugins are recognised, except for the blacklisted ones (kdenlive provides a list of blacklisted, buggy plugins but they are still listed in the list of unavailable plugins). I'm now trying to fix other missing plugins.
