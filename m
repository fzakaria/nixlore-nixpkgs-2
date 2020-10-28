From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hass nabucasa.0.37.1
Date: Wed, 28 Oct 2020 23:02:49 +0000
Message-ID: <101958.c718257185@nixpkgs.nixlore.dev>
In-Reply-To: <101958@nixpkgs.nixlore.dev>
References: <101958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101958#issuecomment-718257185
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asynctest is still broken on python 3.8 as far as i read this issue https://github.com/Martiusweb/asynctest/issues/132
so enabling it would result in failing tests?
