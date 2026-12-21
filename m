Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852065;
	b=4YC7Ksk3rzF7b6mXBOCfVMPYzLoHLqipUE39X5Ywg9DA8HUp3ky2L+T3YV8O/vr17Mjb
	 ZD10NwV54x5qNtz2Fk0tDRnJkfWmehBZFCRVvZ99rqOTSZxdS2ZqOz24ecnyVhbtInacD
	 sBfEO+1NhRh/WOp/vzqcyUhMLIJXAHMbwyQ7MEM8z+BNXXUWGypSLGbcH0Vatu7XxPOdU
	 ND80iiDVmXiN9wTw6v1g5pqFIjXZg2QwORy/UqRuSMZzm4ngYGwuGvneh1lu6/WuaWpWS
	 P7Zu18jbaZqlYt/KudyidquNeYc3sjgNo0tG6IkMhS9TRGfCZmb2vEmwDM8XOdwMoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
	b=kcSEn8xDZ3ItEiPU4Lvu+6N7Wv4W6qmhMwX+/GqUXKJgMiPVP7RjkgAXsW+LqztSV8zK
	 LCXd8LFojJvH+Y2IMju3WAn4Tzu+HUq2hE45nfKsG0wtmBAOBm67II/TfJzN1tb7I1a2V
	 LlOis5JcoHhD6tnraP7j7SWuhnKGn16q3k3YxkQ2yYwzLUWqGgRK8OshiL10p53AuADvG
	 PNmnWjOgDw/0w5W5jJh/2a8v7IokLsrofI5XliQyGbApQHHFEf/9VVIPipbiOxQz89+DY
	 nsTJ0lILgy27Q8ekfdweEX/NTg5QF3Dsid1OdavZEYZpfsYkN24tEwcrfx2QshViCeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tm4/IAME";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE9C606A332
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 11:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE9C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tm4/IAME
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so2893526e87.3
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852064; x=1798456864; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
        b=Tm4/IAMEjsEx7/SNxMNh9MSUugw5hFvedWwjBz1tM7SVdRnJtFKa6FM3de7mjyHoYl
         zSdNIznEQaPLNW/Fv+piRsvXEnHFr9mGksCm1ZoUzKgfa0/MQVHt+t3ylMbewWQbopAI
         KIuSXEqt9fXpy0Rw7oscGZkISkWAzgt0NzutOcOv6i69uKgbu73VdrXuKI0oDvyp95r+
         2h2Lf8oLAf1oancjCnGLXeQFB0tLK1VX3I9FULVivyZClpZHRNcXdMk4rxIwqkBklQRM
         EVJk8IhCYjkw9lFuDyIIBY2E6jNylw5xvOnI5n3ntcQo+bRShTJl0TFfKOuR5DdGu6ca
         h6ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852064; x=1798456864;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
        b=jHasPrpzUnivNUGUSY516+DRTd4o+X7tDjB75iP1SVjqSnOq8yvZT0MLr3Ktviw3+0
         4DjewxyFVTPRI4uCI5gjUZ+VkcU+7ckqCVfSMg0iu4ZNiTVqYhDPpvKuajDuIhcNK244
         kfalECcrNRmg1H3S8QokbwndZ3ORz31VwzwIV2AsMeljismh4k4Ago8nVlEe4tTnaGl3
         q86X6Rn7Hg2tpoI5+Ny+eHbkqOrVXaB/uPL+OTdtVPEuP2Zu+81tjoGITzJ3ijneakEw
         5ieGg0JsCZLIyzFTlRJOy2wy+T4PyCy6WOHAdOG2GRWuAdjSioG+0QTsk7ETaGb9+L3J
         t3QA==
X-Forwarded-Encrypted: i=1; AL+hErE7/jW80O0ZYnUTxVWv3/vDwAxfvr5+oKHiSRsP6Q2n0DrTkghn2QcT0lBMuiEGwKYaIDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMV8UoQ0Ms5+WZfDNAwfEXIYG/blFwqXJ467Np0GKOMCHPRE8T
	sCe52w80iASs5ps40o+9gxJq0JqyCtJzyCfOdBETfq7Ri094eqRY45k/
X-Gm-Gg: AZFdTZfO1g4SCAjQTJqXqngGc6Am78udJOwPksju5uOFlOK972DdL2FzAMgYHdrmMZ6
	YU6ITTWhi3270RsKVXIcinQkDnMvl8i6mT7S9cdyqq9f/IwbxTVxcl+gjYWOkx0MiA8/t88/4DV
	UdvcPk71m5Jd76LUmaoCCFk1ZAdiCc64fL/uFcx9Ig+FJvUVDAe9qxUKnTQ2qGzPfBV5iQrMGw8
	pPucc7mno5f6PKC3dA/5VQd1lcTNQW6Kvo1g2xwHTU4/HbFSub6hvr2LlNojuHLzzUXpajIorEV
	1+6Ja0XGr+sjft/W0qZsLj+jj95fuhN7cWi8VqkszwnS4s4CcxnAq0fcqCCs9uVFCAD/Zea3/DN
	xovTywioGn0NkeDtBSBwV4Cyoe2IgsC8lJvpI2jDjuq3ngsTHulDoVKenAMnUND8kHe44vCJBDV
	8oTrLT/1+6lgMHt9eYRbxPdJoByGL9kCl1gT8Kxk65afcqtqXI4+Q2mNYGwVILWzGwUiTbElcS0
	ALNo0O5CmPGGLE6d6k4YTx51BCqUKv8xLA1Nd8DY3mrUTvxJBcS96GDj1dvOtJGtKHbINGhH2gA
	8MUS1dLO1OzZeVaXjnC3Ss2zv5708L3utvpDKdy4feFSwL7qOzs9jryNhVZeQz5Ibb8C9LPR97s
	bHJZMgRXyLquVp1g/DBEzfP+Il02v5T8PO+YshKHh4pBZQxPsedLv2Uym
X-Received: by 2002:a05:6512:2520:b0:5c5:8110:fd07 with SMTP id 2adb3069b0e04-5c58110fe83mr1340407e87.67.1797852063119;
        Mon, 21 Dec 2026 03:21:03 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d68b5sm1371084e87.12.2026.12.21.03.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:21:02 -0800 (PST)
Date: Mon, 21 Dec 2026 13:21:01 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Yaohan Li <shunsheng1218@gmail.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost/net: drop the second grace period from
 vhost_net_release()
Message-ID: <pspk2ivairov3r5gelnxlbl22ewgu76bxqrhtjpqa3o2obzzky@zfpghp6fqvjt>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>

On 20 Dec 21:04, Qiliang Yuan wrote:
> vhost_net_release() waits for an RCU grace period after putting the
> sockets, so that vhost_zerocopy_complete() is done touching the
> virtqueue before it is freed. Since vhost_dev_cleanup() is called
> with sync set, it waits for a grace period of its own before freeing
> the workers, and that one already comes after vhost_net_flush() saw
> every zerocopy callback drop its ubufs reference.
> 
> Closing a vhost-net fd thus waits for two grace periods back to back.
> An off-CPU profile of VM lifecycle syscalls on a 32-vCPU guest showed
> close() of /dev/vhost-net sleeping about 5 ms in vhost_dev_cleanup()
> and another 8 ms in vhost_net_release(). A VMM closes one such fd per
> queue pair, so tearing down a multiqueue NIC pays this per queue.
> 
> Drop the synchronize_rcu() in vhost_net_release(). A callback that
> can still be inside its RCU read-side section has already dropped
> its ubufs reference, so it started before the grace period in
> vhost_dev_cleanup() and has left the section when that returns. No
> new callback can start, as the backends are already detached.
> 
> Closing owned vhost-net fds, with or without a tap backend, takes
> (median of three rounds of twenty runs each, range of the round
> medians in parentheses):
> 
>   fds  backend  before (ms)            after (ms)           change
>     1  none      11.82 (11.75-11.83)     7.81 (7.78-7.83)    -33.9%
>     1  tap       11.63 (11.63-11.69)     7.70 (7.68-8.60)    -33.8%
>     8  tap      100.73 (99.75-100.79)   56.65 (56.51-57.91)  -43.8%
> 
> Fixes: 803b45f83129 ("vhost: synchronize worker freeing on vhost-net teardown")
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  drivers/vhost/net.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645e..d14b944905186 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -1452,14 +1452,17 @@ static int vhost_net_release(struct inode *inode, struct file *f)
>  	vhost_net_stop(n, &tx_sock, &rx_sock);
>  	vhost_net_flush(n);
>  	vhost_dev_stop(&n->dev);
> +	/*
> +	 * Rely on the grace period in here to also cover the zerocopy
> +	 * callbacks that dropped the last ubufs references in
> +	 * vhost_net_flush().
> +	 */
>  	vhost_dev_cleanup(&n->dev, true);
>  	vhost_net_vq_reset(n);
>  	if (tx_sock)
>  		sockfd_put(tx_sock);
>  	if (rx_sock)
>  		sockfd_put(rx_sock);
> -	/* Make sure no callbacks are outstanding */
> -	synchronize_rcu();
>  	/* We do an extra flush before freeing memory,
>  	 * since jobs can re-queue themselves. */
>  	vhost_net_flush(n);
> 
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-feat-vhost-net-release-gp-1518f1b3efc4
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>

The patch looks good, I'm not sure the Fixes: tag is needed though -
this is more of an optimization than a fix.

Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>

Best regards,
Janis
