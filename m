Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597471;
	b=Rg+HJO/ADEjUiH96xTU0X2txDyBclmrHe11pt+xO0pYKpVTDe72ltrqNBBF7yaSoa1ZO
	 LfyDwVx004qW1s2WFsLkhvYbuhnBw5bpxVOS7SRt+G4nPGJ/hLxfcwVwHsrJ6Uv3gkccs
	 GwSXqyzwT8sIaPi2aQj3YcFc6mbMQzXGkvB3kAdrJMaMoi5pfmNClx1DWLh/bNVvwN/EM
	 DeOIog9y23gf+lcK1QT5UuPzM/Kr0s1oCj8++pwgdWmr1PbbEmtPtvGvWuDADsEvq+oJl
	 NxuQqpntlosdwgWOrd/bb3iuJ7RdZRHmEoYWO3U7d25QILH5mHz342DDz/DU79ntIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597471;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TP9ak1KYdIMtwilYrc1MXHp8hnk08n4hVs83/L/eYBY=;
	b=ak/8ikyThGOM7yzZwjxrc+73GnZh2yDOn6+zv4dCNFlkks7wANM5AVufxi32xJHyQJj6
	 Ir291g5Jfi0GFcBoamHp8v9QlArP5nFYYrS18jgsy4X2iBitVZe2sxgeczQPjA2zhxfnA
	 Yfd6EEAE8JZhUMfF3yxu5C6sZcjesUWUNIT/S38bcZHozKsZ4DCIyfE/9Oc8KI1oWBSjP
	 rokrb3bJLP6g7u6c2ETB+E4zvwAxDgcKkL2PtxGUI8+/NNa/oYZ+Qyzi3QWG1TL1V/Nm0
	 jH+Rrsn2UeamHma4W+7qKgLTRliUDoE8eKNv+OB6KiuFacg/+SkFsBT3XnL6Aatwtlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJbZn9Lj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6EE606A33B;
	Sun,  6 Dec 2026 22:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJbZn9Lj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261371F00A07;
	Sun,  6 Dec 2026 22:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597471;
	bh=TP9ak1KYdIMtwilYrc1MXHp8hnk08n4hVs83/L/eYBY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QJbZn9LjTczj8B6WXrksjXvb18JbnkMGczgf/t0h1Z5u8LwDpLJZwPnHmnNbfDGnP
	 2ASQQO9umC3dPXqAXNvSrAawJYNgngqyHAihGfB738yha0DrafWEu8cJ0k2byWgMRj
	 wZ+J9m4Z9GoGrl2RNxxdeSifK73r37pE4B/hyMBwaQuLsIrUEwRTZgH6CHlDiuShbA
	 zq0VAD5GL/7I4Sm7jFA7nD+siaBBZ37/y42QJ0VeasJAfowrseefO5s+O4skrZBxuC
	 p2gayZKXJudyxyKj8zcWSVKVeMdqKTDzyMF1FvkvpVd/O3TiV5bJdiwSKa03CoAu6l
	 szXWnNMCU0rsg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB403808236;
	Sun,  6 Dec 2026 22:51:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179659746964.2792667.16917927532621101099.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 22:51:09 +0000
References: <20261130105008-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261130105008-mutt-send-email-mst@kernel.org>
To: Michael S. Tsirkin <mst@redhat.com>
Cc: torvalds@linux-foundation.org, kvm@vger.kernel.org,
 virtualization@lists.linux-foundation.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, david@kernel.org, elb12345@hotmail.co.uk,
 eperezma@redhat.com, francesco@valla.it, gubin@cmss.chinamobile.com,
 jasowangio@gmail.com, jhubbard@nvidia.com, karthiproffesional@gmail.com,
 michael.christie@oracle.com, oss.patchbox@gmail.com, sashiko-bot@kernel.org,
 shakeel.butt@linux.dev, shunsheng1218@gmail.com, stjepan.poljak@gmail.com,
 syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com,
 u.kleine-koenig@baylibre.com, virtualization@lists.linux.dev,
 yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com,
 zhaoguohan@kylinos.cn

Hello:

This pull request was applied to bpf/bpf.git (master)
by Linus Torvalds <torvalds@linux-foundation.org>:

On Mon, 30 Nov 2026 10:50:08 -0500 you wrote:
> Sadly, a bunch of issues still left. Working on testing and merging.
> Notably vduse is still borken, and v3 of a fix just landed in my
> inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> 
> 
> The following changes since commit 5570a998b884c988dbe105430d7e2d8e9411e37e:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] vhost,virtio: fixes, tests
    https://git.kernel.org/bpf/bpf/c/d06ce6f1eb5e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


