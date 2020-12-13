From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Sun, 13 Dec 2020 16:38:48 +0000
Message-ID: <89118.c744034075@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-744034075
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On polybar you could write a button module, e.g. on my polybar I can toggle mute by clicking on the volume icon:

![image](https://user-images.githubusercontent.com/13085275/102017909-96705b80-3d61-11eb-8de0-8ffab3bfdb71.png)

![image](https://user-images.githubusercontent.com/13085275/102017916-a2f4b400-3d61-11eb-8280-b98c1b9a7d2a.png)

While it's not going to be in the tray, you could position in before or after the tray.
