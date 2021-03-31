From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmap: 7.80 -> 7.91
Date: Wed, 31 Mar 2021 18:33:23 +0000
Message-ID: <118158.c811317908@nixpkgs.nixlore.dev>
In-Reply-To: <118158@nixpkgs.nixlore.dev>
References: <118158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118158#issuecomment-811317908
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused why we even have copied one expression there. Aliasing should be fine for now, if we license thing re-occurs, we can only make the new version available at `nmap-unfree` by removing the alias.
