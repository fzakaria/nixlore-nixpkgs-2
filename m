From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support virtual Nintendo Switch Pro controllers in joycond
Date: Thu, 07 Oct 2021 11:54:26 +0000
Message-ID: <139502.c937720288@nixpkgs.nixlore.dev>
In-Reply-To: <139502@nixpkgs.nixlore.dev>
References: <139502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139502#issuecomment-937720288
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the aarch64 and darwin builders are overloaded. The update could theoretically cause breakage there, but I think that's unlikely. I'll merge this now.
