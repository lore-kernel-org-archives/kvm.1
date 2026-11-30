Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075567;
	b=UvEwdL2CtvgSoWuSPEM2yptbyyYOrkFyRTIgKKaU7NNBGvq3VU3m1Dj8LjXXKOHxoGhk
	 3RgLLYmHxafaT7O0+FjBEmlVg4QlmVr6soVJSQcZ0ZQzks3lp9Sl1FKBoMBfMEKYN5qpA
	 VtNqVa6irg+DAgsO5A8Al+nKqsbPtS1cw2DDkOUAwhljw8fUQsG3Ej5kEtjqgpLYiPz8K
	 vKIIpY8Dq7m7cws61IJhcXcNXOuxvY56ZwbbLZFg+NSFZigXT2Ou0ERrEj5hctQzShve3
	 CITjHXVYkPd8KSs3RDGQ1QPbS3v0RNtouSZvoK0R16u3JwjWQUKil4PUVQ7UVkNPriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075567;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=C4HoqXpsff1brFe28oZT8jfEws5s8VhfDPK4GmXExAE=;
	b=LqzqNS7ZJNVBC+oZmYIJ3lU7WDsWc7EpZ585HCxsO5q+VY0tQZ4yoHXSESAXexWTts3K
	 PZoRWfRlInA1WN79huO7QTvD3Ei+jt9uQbepZYuWStA7ia+/W3w0cvCEH7Df6L7AIgd9j
	 7rMk4WOLdw93JoVr62gHmOQspeTARdBeVRCPqqv0U2frlpBTIPGBr8fhbIkwpF3xgDM7s
	 HYkzmmZzZGDoRqdqKI+htC89q6OfH6ccyHS8cSWwifBEFzvp+YfL4N26lxbjA3093jIcg
	 P7Hd740jPBp8qaNWnmNSY4CP4Ipsj+vWwUNjQLWjKqAVOXKD0qT7QQ3894zctF73iIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHNjTKO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E919606A31A;
	Mon, 30 Nov 2026 21:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHNjTKO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7ACF1F000C1;
	Mon, 30 Nov 2026 21:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075566;
	bh=C4HoqXpsff1brFe28oZT8jfEws5s8VhfDPK4GmXExAE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=JHNjTKO3SvvFsHLG0ppqf0uxVzkvz00sxNtmcvWMG6cS2gA86/Y/HhevrZ7fksitK
	 l8Xx1NUyJpd6y/Vb1yW2YY/Ln851Y0kZgWpvjAZQDrluHJZtx0W+sW92ChY61JmT52
	 1ifiPZTdYoYJHQ7CxjLXSdmVQt+n8iwND0x5+gpM0f5CHxdDVYXAWk5x+7Z6xRGySR
	 3h9Bf+Gcd3qXqsUbHHYShH+unmRZI9Yq6Am5IGKJlrbf7X/M+6zPwA7dj8H9t+im3N
	 16gtfU7eehQoghuKswqI/rCxqilFkkRVVIcHY6SQAzM4nA1/tkMZhgyOB4y03IO/z0
	 LwwiYcxaHyCfQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEA3638068C0;
	Mon, 30 Nov 2026 21:52:46 +0000 (UTC)
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261130105008-mutt-send-email-mst@kernel.org>
References: <20261130105008-mutt-send-email-mst@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261130105008-mutt-send-email-mst@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus
X-PR-Tracked-Commit-Id: b31ad78b6fc87209556621f615020fc02390f005
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 95c201c4d3b78d2a1f273f40b13106a566de6272
Message-Id: <179607556539.4041564.4077642661645801598.pr-tracker-bot@kernel.org>
Date: Mon, 30 Nov 2026 21:52:45 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, david@kernel.org, elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it, gubin@cmss.chinamobile.com, jasowangio@gmail.com, jhubbard@nvidia.com, karthiproffesional@gmail.com, michael.christie@oracle.com, mst@redhat.com, oss.patchbox@gmail.com, sashiko-bot@kernel.org, shakeel.butt@linux.dev, shunsheng1218@gmail.com, stjepan.poljak@gmail.com, syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com, u.kleine-koenig@baylibre.com, virtualization@lists.linux.dev, yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com, zhaoguohan@kylinos.cn
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 30 Nov 2026 10:50:08 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/95c201c4d3b78d2a1f273f40b13106a566de6272

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
