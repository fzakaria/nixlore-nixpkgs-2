From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Tue, 01 Jul 2025 16:20:31 +0000
Message-ID: <132646.c3024716162@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-3024716162
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanderio FWIW, the preliminary conclusion in https://github.com/NixOS/nixpkgs/pull/380987 was that we need to reach out to the systemd folks on how they intend `/etc/hosts` to be populated. Unfortunately this has fallen off my radar and I'm very stretched for time right now. Would you be willing to continue the efforts in that PR?
