From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python-engineio_3 and python-socketio_4
Date: Tue, 16 Feb 2021 06:57:07 +0000
Message-ID: <113247.rc576586567@nixpkgs.nixlore.dev>
In-Reply-To: <113247.rc576493360@nixpkgs.nixlore.dev>
References: <113247@nixpkgs.nixlore.dev> <113247.rc576493360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113247#discussion_r576586567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
> @@ -36,7 +36,7 @@ buildPythonPackage rec {
>        Socket.IO is a lightweight transport protocol that enables real-time
>        bidirectional event-based communication between clients and a server.
>      '';
> -    homepage = "https://github.com/miguelgrinberg/python-engineio/";
> +    homepage = "https://github.com/miguelgrinberg/python-socketio/";

Please fix the commit message for that change.
