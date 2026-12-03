Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261129;
	b=EY0cwNuG0LnDLqTC4YEdZD6q2tdeJ6F1k8+oARjdtYzvrwMhdYtDE9quYWmhsWOkWib1
	 iu1aPg/lFTxwsfZAQhYx/iJvVny1YbZwvU6AQ8csvjCVmZZxpRz6nJcIjGKC4nhLWo/Xq
	 yY3YHWf3ChT384ks3sEFQxNVVhCPGFWKk3klbUAdPNU47d7GpuM+MkMO44gRxRcytc33r
	 6IiCUjeCP4LsPbhhs2PUy6Oftfz4PbuhxKqfFuCoif7jz/PdkwqncN9ZcuFf5n2A8HBIX
	 OTSK1kkh9fHFKx2hK+JNq5oc+9eOgHEWngSf8d7tkSTf/CAziXfC2NTVTnlVlhkKPBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261129;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=8b78VdK4Bnuupr/NU8LIyb8kfcj3W3wApevE8xVNPy8=;
	b=wibDg/KUfov5ZoUtu1LyrMGqR/NrY9nbfacdJceI31kDcmhsKGbAbYdEP3x0VpuMDesi
	 45ABoosolbF32h02CwUh3p+MS7reeYEzi8JsZ0p81XuK0Q/9g3jrkTKXaDn5co7MTIdTS
	 lwjtIVbK6qTCiFVI3wc7aWlDvnNcle/8BVYobxq/SmoKrVFXi32Qd1RsrH/KEvOVVf9IH
	 72/mwSHXkBr3elG76VCK9D6sVbiY1wpdWfr1gk7g4lGWmMcJjoGUJcXcNVElWo3Vyt4AK
	 OuqyFwIG+lZ65FZh1cP2Xfz3gQHGf2/TFzYCUT9qjln7zlKw81wAMyO/6N4iTDaMRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wz319NpZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330F7606A322;
	Thu,  3 Dec 2026 01:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wz319NpZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B834F1F00893;
	Thu,  3 Dec 2026 01:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261128;
	bh=8b78VdK4Bnuupr/NU8LIyb8kfcj3W3wApevE8xVNPy8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Wz319NpZ94NRxSBZwZ5QYnc+MeKwLUlsumJQvdzgqw3mMllWcga3i5tklYP2ymdB6
	 e4Tn9Cqt8p8BvEbsyxRwNrIe2GjU6+bpNNEvsqXU4GKdXOd2v/EQ40FP/nfzSZOtfV
	 Jsn1gbnMah2Z3M2DCQSGpZtQbRsM82gYhaDzCZfeaCxaTbKXZzv7zXx/j183krD0s6
	 v/DiMrF+sd9N3VHr1IuEzkB3wBtrMmRS6Gmh+lXhY7NmqyqaUYyJJ9WvRZoJNhBnz4
	 l+y1qUcAZ7BPrXnZ04OXw2WgoKDloiz7e0S1Sl90IW88F56q9VD/gBmlf4VIItE4eb
	 r6YpFNh9fzYWg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE9BD3808236;
	Thu,  3 Dec 2026 01:25:28 +0000 (UTC)
Subject: Re: [GIT PULL] vhost: bugfix
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261202195035-mutt-send-email-mst@kernel.org>
References: <20261202195035-mutt-send-email-mst@kernel.org>
X-PR-Tracked-List-Id: <kvm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261202195035-mutt-send-email-mst@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus
X-PR-Tracked-Commit-Id: 700737df3b825a1b9d0724acfc62b177f1e723df
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
Message-Id: <179626112733.2281765.456190996727071486.pr-tracker-bot@kernel.org>
Date: Thu, 03 Dec 2026 01:25:27 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bioloidgp@gmail.com, eperezma@redhat.com, fadouse@pm.me, jasowangio@gmail.com, minki@morningstarsec.dev, mst@redhat.com, stable@vger.kernel.org
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 2 Dec 2026 19:50:35 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
