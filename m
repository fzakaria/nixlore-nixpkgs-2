From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pantheon-tweaks
Date: Thu, 26 Aug 2021 00:08:43 +0000
Message-ID: <115222.c905957324@nixpkgs.nixlore.dev>
In-Reply-To: <115222@nixpkgs.nixlore.dev>
References: <115222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115222#issuecomment-905957324
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Did some initial work for this

@bobby285271 great!

>would you like to try that?

of course

works great. only the force darkmode did not work in minder program. haven't tested more...

![Screenshot from 2021-08-26 01-55-48](https://user-images.githubusercontent.com/91113/130879737-bf857cb0-4f39-436b-8745-b451d3c7a699.png)

![Screenshot from 2021-08-26 01-56-13](https://user-images.githubusercontent.com/91113/130879741-f2ec680c-1f2f-47da-b3e4-b75e6cddacb5.png)

maybe it could be enabled by an option like `services.pantheon.tweaks.enable = true;`? So it's consistent with other options like `services.pantheon.files.enable`.
