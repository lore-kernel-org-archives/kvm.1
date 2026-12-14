Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274728;
	b=HNnLgRyj4dA1wMAqZmFlc7K6hQdF05GimMQdrF74eud0+tfAEYnug/2/81xto5LQ1zbn
	 gXdlUi/fW0c4rQUMCta/bXKMWPZErVq5f/KEGMNoLNjf1AT2AqEklwGGQV5cEMCn8ti8U
	 V1GUilcog+iFxwjc3yJxcDiIyu5wNq3IYPehra7PM3LOGXRt3M6ttfRss7ao+ttGjfZKx
	 ceDkDjSEgzbbbHkUPfnrCGWgURPIIQGZjPBvrY9t8czg7tMDGHgBKOChRxzTBdozGOkYE
	 e0+0ZX7gxjiHEWYBzeFcGkQSf8e09Ac8OZ9wScY9Qwf+Mh5AoXxDFBtAU25X+XF5qrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274728;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=UrcwhK7KA0oOqnDv3kKTU9pd+MyCE/Btin4+Z0U1SF4=;
	b=Uet5zn03T5FaqWNW9IdCKm8mABy/WxszwWX7e6FR3zsh1ZDUO0bvrJwj00rLGndEENmN
	 Fe3I1HHZQWGdM5q/sOr13P+NUBa8Dmpg0eqExhaIcyd+rPVXHTTmKysM+dbwSovyXnAF6
	 0SbD+C0heF7k+Y/gfEfLng7IpTt8xFw5wuEIKrchVvga12MDhX0c+mX8kipefeLXN2499
	 tqvyyrHl2vhsbeOQwqVJNdg5PpELVLLCNJWbSL938VHYXM0suDqV+kfh6blDkXd757NWX
	 MraVamGmTV9HP4areT6Ls+Y6iHdvo5evSpgHHifKDV1y7AVXJx4DhiAQHCMQgOkhkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkOvHEqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEB0606A327;
	Mon, 14 Dec 2026 18:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkOvHEqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64ED41F00936;
	Mon, 14 Dec 2026 18:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274728;
	bh=UrcwhK7KA0oOqnDv3kKTU9pd+MyCE/Btin4+Z0U1SF4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GkOvHEqr80xa/xewHtRs+CD6fsf86F2N3dcLAEyxdlbS0/cZRYgYpzpDl8TeD/108
	 be+CGPULNIgGaXsTNEpVFPiUxmiTfGuPsY/UyLx7pNfbxMu2A9I+HIQ8mb4i5Jwj8/
	 TV5UGNm8zDcVHQlkaK16tW9V3rvidvq66o1sQTAvwvnYBjiT1oTuRfXNFjYSiN/dnx
	 ynlQOBF5xZawbJn3HZ86IObLZbuatyi1rd0h7HGxl8hg1rUqGFxDLCNkUyY4EJxh6L
	 VumMgquG3rmKextUOiRyVIJ9y/mzq1n3gzGwwBmkxKgkmj3IkJHGxqZUe8C8wnJeSm
	 Sx45fqXG9xTJw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59CDD38068C6;
	Mon, 14 Dec 2026 18:58:48 +0000 (UTC)
Subject: Re: [GIT PULL] vhost,vdpa,virtio: fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261214061223-mutt-send-email-mst@kernel.org>
References: <20261214061223-mutt-send-email-mst@kernel.org>
X-PR-Tracked-List-Id: <kvm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261214061223-mutt-send-email-mst@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus
X-PR-Tracked-Commit-Id: 4d74498026f88e542cee8d8f95d6dacd8815e03c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 741be8d29b7ed4f9410ff8e70589e93b816f150a
Message-Id: <179727472695.3599493.1542759474170266701.pr-tracker-bot@kernel.org>
Date: Mon, 14 Dec 2026 18:58:46 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, alexander.h.duyck@linux.intel.com, dtatulea@nvidia.com, eperezma@redhat.com, fangxy@xiaopeng.com, hruben@meta.com, ljs@kernel.org, longpareto@gmail.com, mst@redhat.com, ndokutovich@gmail.com, nikolai@kalinidze.me, oss.patchbox@gmail.com, raoxu@uniontech.com, stable@vger.kernel.org, vladimir@dfb.sh, xiongweimin@kylinos.cn
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 14 Dec 2026 06:12:23 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/741be8d29b7ed4f9410ff8e70589e93b816f150a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
