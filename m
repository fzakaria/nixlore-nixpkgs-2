From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FileZilla file dialogs cause crash with GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Date: Tue, 08 Jun 2021 04:50:50 +0000
Message-ID: <122574.c856437171@nixpkgs.nixlore.dev>
In-Reply-To: <122574@nixpkgs.nixlore.dev>
References: <122574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122574#issuecomment-856437171
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it needs wrapGAppsHook
