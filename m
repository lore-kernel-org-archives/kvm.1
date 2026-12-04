Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410561;
	b=scEhEEBcK8DuTgArp0Ks+538KGoc2neH9k654JDkjKlaitRxtCRQdnoefhLuvOkxL3gc
	 78HmiE4cU6A5Y39HAQWxV7ry/qrPUgLlOrs645Iucqb+PYHNxkqpABT019jGJ5sU2D/A3
	 MOsfvwLBmOhz+4mFoPj10XIWyA9HvTA7fEmmWsaJh30LOMl4pbAGX8VHgoirxL8HEb3dY
	 uRakI8lvfj1Et3mtTJLAdhAkID7dus7egpfpsRIktQKaepWFoUy6DcubdSUCU/94wJnMC
	 IhpF6oyyaq4v1+6xw2Bkwy4DXKp1cWaxb9sk3Yzf/A+FzieUNIdAmmkWLED2tcmRCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410561;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=8VwRFBzm8CKWcJHG67nTTKTYZyCIucoJsqkN+g3gTi4=;
	b=TF1cHMIenUF9VDU6N8VqFkEeHtmOeGPgCpsBLNYie9iGdxK6Ql90w1q9PW0IGyBz22VV
	 o45zGp1NFQIqGiuRVRvmn4ppbFB4TChW073aJgKPYPNkrGphm8nJvH1qqcTZNjxAcLN1D
	 rr/Uwj2ggiXJIiUDErPUPUvLk/aXeJBKSInlD+av3/npjWqEzIvq8fExp0AlO89yfDLe5
	 R9H185CqmPodof6fBaKGgITcW/xnsftVG/TopfQIr41TxJ6o6DAVui1YZUkYD6RTzFm4J
	 QTi+vPHcn7kkdOIxjbxDOIrzqh1c7iIxXijkmdqPmQYamnS80oc6n8ECg4RBY7EPw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/jEdYsY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC489606A322;
	Fri,  4 Dec 2026 18:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/jEdYsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95D11F00936;
	Fri,  4 Dec 2026 18:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796410561;
	bh=8VwRFBzm8CKWcJHG67nTTKTYZyCIucoJsqkN+g3gTi4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Y/jEdYsY1M9TaI+/ExMsW4+x753w6TcBtZTVY4Hs0GruAUN+U1NqeuvZgiQxuG5qL
	 MewWdKm82VatM+aI4lfgbXOxfqgXzeXUZbCK9nVpRao2NmPKRvNkfMOOzk5U3bBRV/
	 RvicwGIpOfIsECgTylPitXKZajOAgqphxJGeNbJN6DY+tSgcbb+JTAiOuSIb9Wr1c1
	 xX7dKqOlZpN7o72tIQQZMWXJo49tnfYDsikk+JNEFWxoimZ8NkjeRuFFirtYqU/CFS
	 kj1YHlG30vdNBCQtQ8dBqHtOOpkKIcaOXxUEXgkNWO+NAza9CqQ840I7K/m9VmV7G6
	 FXRjta12q2bjQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C8D3808236;
	Fri,  4 Dec 2026 18:56:01 +0000 (UTC)
Subject: Re: [GIT PULL] Too many KVM fixes for Linux 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261204175712.2153471-1-pbonzini@redhat.com>
References: <20261204175712.2153471-1-pbonzini@redhat.com>
X-PR-Tracked-List-Id: <kvm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261204175712.2153471-1-pbonzini@redhat.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/virt/kvm/kvm.git tags/for-linus
X-PR-Tracked-Commit-Id: d82c92691a1e001ae75083f7d4eb9350d4a8ec27
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
Message-Id: <179641056016.1825494.2616030964679845519.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 18:56:00 +0000
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri,  4 Dec 2026 18:57:12 +0100:

> https://git.kernel.org/pub/scm/virt/kvm/kvm.git tags/for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/5dff0c81e94cd72d52bdfbb6044462c1be10f8d0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
