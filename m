From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassx-community: Text and images are cut-off
Date: Wed, 19 Aug 2020 09:29:42 +0000
Message-ID: <95749.c676027320@nixpkgs.nixlore.dev>
In-Reply-To: <95749@nixpkgs.nixlore.dev>
References: <95749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95749#issuecomment-676027320
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm strange, I am not using any display scaling. Currently I am using lightdm + awesome wm on x11.

Using a different theme does not seem to make a difference.

All dialog windows also have the same issue:
![2020-08-19-112256_1918x1158_scrot](https://user-images.githubusercontent.com/6740669/90617008-7515bd80-e20e-11ea-9b18-db698c0cdb36.png)

Resizing the window has a small effect on how the text is clipped.
Tall:
![2020-08-19-112728_1029x1131_scrot](https://user-images.githubusercontent.com/6740669/90617478-0422d580-e20f-11ea-8ffc-a96effcb3cf1.png)

Less tall:
![2020-08-19-112739_997x428_scrot](https://user-images.githubusercontent.com/6740669/90617484-05540280-e20f-11ea-8bea-4b864162406a.png)
