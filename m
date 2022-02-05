From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Sat, 05 Feb 2022 20:26:47 +0000
Message-ID: <150837.c1030693528@nixpkgs.nixlore.dev>
In-Reply-To: <150837@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#issuecomment-1030693528
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. I'll check this, thanks for noticing.

re release notes: I'm honestly not sure if OS Login and old login path (via adding mutable users) worked well before. If they didn't, we effectively fixed a bug. Other than that -- should have no visible changes.
