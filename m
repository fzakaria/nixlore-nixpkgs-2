From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpeditor: init at 6.10.1
Date: Tue, 07 Dec 2021 13:25:29 +0000
Message-ID: <148304.c987924054@nixpkgs.nixlore.dev>
In-Reply-To: <148304@nixpkgs.nixlore.dev>
References: <148304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148304#issuecomment-987924054
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we still need to pin Qt version?

cpeditor exactly need Qt 5.15 or higher (Qt 6), I think it's better to pin the Qt version.
https://cpeditor.org/docs/installation/build-from-source/
