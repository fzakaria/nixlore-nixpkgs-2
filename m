From: "seandheath" <seandheath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell extensions: gsettings does not find the schema.
Date: Tue, 28 Feb 2023 12:05:43 +0000
Message-ID: <92265.c1448068854@nixpkgs.nixlore.dev>
In-Reply-To: <92265@nixpkgs.nixlore.dev>
References: <92265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92265#issuecomment-1448068854
X-GitHub-Login: seandheath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this with the `gnomeExtensions.easyeffects-preset-selector` package. The extension launches but every time it is clicked it sends an error:

![image](https://user-images.githubusercontent.com/6528011/221849885-cc865e24-d5d7-4284-834a-d877169e6107.png)

It looks like this affects a few other gsettings programs, any fix?
