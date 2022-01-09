From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shotcut: GLib-GIO-ERROR: Settings schema 'org.gtk.Settings.ColorChooser' is not installed
Date: Sun, 09 Jan 2022 20:32:29 +0000
Message-ID: <154150.c1008371509@nixpkgs.nixlore.dev>
In-Reply-To: <154150@nixpkgs.nixlore.dev>
References: <154150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154150#issuecomment-1008371509
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further thought, I've converted my PR to draft — it works for me, but maybe bringing in gtk3 for all users of shotcut is not the best solution. There is a somewhat relevant discussion in #87667, but I need to investigate more.
