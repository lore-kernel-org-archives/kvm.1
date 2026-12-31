Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740613;
	b=vBJ4SB1wsToCxfHtL4HFeXA9fyEKaJfcWqPUFt6PC3lOYoBUUW3JS0e3tJxu29L3DmP1
	 idtP8cl+4B0NakvA0fQM4T+kp4SJGzsORlVlZx9TfSOFYU0QFmUQt+V5P1+8scaUXhCQo
	 KSYXHpTnpShyYkABFSM5+HDpcuonlk3cmsJvW5eliO/CcTUsVf8suZ43FbHUgz3rSh4Bm
	 /8u+ug13dsapgT51B4nA0A0lLHqJN/12jTKQrCzZLGMk5K9O+Mbeb0YHGH76ym9xTloAp
	 9/TTkhGZBk7GVKCNpPVK6kNCTMt4XeuwEyzkJStpGvOivK+3ztanYoO6EMT9fr6wW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740613;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=xsLIZla55CHP1Xkm94zlUhmjgb7yvik4/YwRR6nDxR4=;
	b=XdX1vU6UyrJRl2JGRESrOmn8f5Y2IT9NnM6aG+h0OmoWKTtjSlK6vT6Zjx/KDMX2+fw9
	 r1OwxU3vBy4xtwfbPDF/qMLpud2JBKpySdXzPpRXuwOF7z0vq9Hb9xnayFXn1gJrwS4T6
	 uCTce1lotR2t9c+fZ6rZQoj35Tkkq63oDkPN3oq6qOZTiEqs0XPuCkbash6NKcv9eow/X
	 DQ1bi7+b3m0tRRKWprRxBCccIUrVdfBYNRnAeM8Hi/Qr7i3DsUeeS+TQg/k5D5uMXJuwS
	 mHdpr0Xagf5gPnepJOAf7GJNYZViR8M2enjBDb/yX+WbPD6VCxVBtDJQf6hlSy1YA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUJTzEQp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31778606A683;
	Thu, 31 Dec 2026 18:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUJTzEQp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4221F000CA;
	Thu, 31 Dec 2026 18:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740613;
	bh=xsLIZla55CHP1Xkm94zlUhmjgb7yvik4/YwRR6nDxR4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=IUJTzEQpfG5WU445sprKIkurcXa/0OINo0L5zKBNJjkVKEBXq19T5soVz+uCWqtRy
	 BtZBvZ2wF+0crL/KR5NOsC55G259ZVmFD2WouHTEfV18NpRHOPx7Ksh/arv3qlsyXL
	 6RLGFU7qLBg9mGwG7oATAAIHby+z7Ma21lJ7v+xPaPCiHd4a/8RsoeXd44c6E5tn3A
	 KkQgPY4hh9oo89EMCLBJMIh1cjplNSBJ3j8aKel9KfH+tJ2GV985wTMDCF3w5VE12j
	 crgdzYdnUm55z09QD3XD0HSekvYcATAXRlD6o3WZEJWLGXYdXgKb6b1VgUizt6sMZ+
	 xkioDqRdP8cJA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 009283808211;
	Thu, 31 Dec 2026 18:10:12 +0000 (UTC)
Subject: Re: [GIT PULL v2] vhost,virtio: fixes, memcg accounting
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261230165138-mutt-send-email-mst@kernel.org>
References: <20261230165138-mutt-send-email-mst@kernel.org>
X-PR-Tracked-List-Id: <virtualization.lists.linux.dev>
X-PR-Tracked-Message-Id: <20261230165138-mutt-send-email-mst@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus
X-PR-Tracked-Commit-Id: 17761b73b318d3d4b512ec6bc22dd7199bdfe1f2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 35dd26af0359382df4ac31d93fd97c1111730014
Message-Id: <179874061167.4125937.15307830351865768412.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 18:10:11 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com, flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com, physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org, stjepan.poljak@gmail.com, yangguikun19@qq.com, yhlee@isslab.korea.ac.kr
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 30 Dec 2026 16:51:38 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/35dd26af0359382df4ac31d93fd97c1111730014

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
