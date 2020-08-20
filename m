From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename incorrectly named vim Dracula plugin
Date: Thu, 20 Aug 2020 13:37:30 +0000
Message-ID: <95371.c677669600@nixpkgs.nixlore.dev>
In-Reply-To: <95371@nixpkgs.nixlore.dev>
References: <95371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95371#issuecomment-677669600
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was already implemented by @gjabell a while ago in 8eb8fa153e3ac796566fbd2077360c63918c74d3. You can just specify `dracula/vim as dracula-vim` in `vim-plugin-names`.
