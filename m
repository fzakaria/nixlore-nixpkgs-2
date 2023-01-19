From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lower than expected battery life on NixOS
Date: Thu, 19 Jan 2023 10:23:59 +0000
Message-ID: <211345.c1396745280@nixpkgs.nixlore.dev>
In-Reply-To: <211345@nixpkgs.nixlore.dev>
References: <211345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211345#issuecomment-1396745280
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Are all (or almost all) other USB power estimates suspiciously zero? I was in a similar situation and, after disabling the camera, the audio adapter started reporting a large number instead. So I think this number is actually a sum being reported in a misleading way.
