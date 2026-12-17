Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516113;
	b=HUnQRNzvAGRAa16n3I+1eI25Ctqvu0qcfXcGSTp1O0LozL8Sg5hIliwuMxSCdIUIGdKF
	 vok/GyyA7jZ40TWqy/2Ry6TnczYCzW0xrdEL8KxTB4d49iC/UTqKb7eWH7wm+BqdDESp7
	 l5ROtpPf+3AeupPjT/JF2rSE1KMNeAiKoJGkiV6o+JQa1TGs5UCXQoXjNwstWPuy0qIZA
	 ylsoDuIo0/gI5lxfqclZSVSnpQLaQbBcCWy32C28iNBXisbpIGZ4rWaursWiOpRVpGCYO
	 keKGthBezqaJGxMUNtt7YjuV1x0qV395piDNjRxJgHtn02CQy8TomV/mpqAJWo9kHRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516113;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TKMsjclrOnvXeI7mb5+WuJUfJJg6i6mPLM/01HMv/LQ=;
	b=1gXdMR0ErQSKdFMtKLdZBbfELCGn1jjzkgct2pgBe/RTXrFxLIwG0Bnjlx9drB1l4MnI
	 mbVgJ/acK2IqGCPzWxzq5plfmGcPe41qCfCbtFh4JVWKLGtewohd24QIXOJ4RonqfWZBu
	 5kkUrsXYlqAWrHcfxoGvQvxl4yy0J1IYAq1OOqmPO3WWR3FvyNPomzA7pAqwbkpPPeQBe
	 gJ8fWKqyq+M/hBhYqdVQlflHEW/r3/0YB63pjrT5Ama0AZWDRFkoYNSjQgHl6ngg7/fTc
	 jXw9por7ReauB0JMb7kystZwUnh9sGo0ditoivWeBoG0jai+8t52Tk47MiasuSjYumg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AK3WRCtH;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E599A606A31D;
	Thu, 17 Dec 2026 14:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E599A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AK3WRCtH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=AK3WRCtHIZeOdBfLiq7o4yUG6reYnQC26W/VLAZZ7CUx4CNmrwWamlxXIa52lzBk78L+eL4sB39ni
	 Kt5z+JwJCsgmKqfdsv85Aoe0Xfsf2BNwzeBXPQj7u/bVAIBu5MUmfD4nCklT6SwMo3VAam0b+I9JKy
	 8bfrTEw6lG6P72C0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b23eb44dbe-19a9f;
	Thu, 17 Dec 2026 22:01:41 +0800 (CST)
X-RM-TRANSID:2ee56b23eb44dbe-19a9f
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b23eb3b38d-06762;
	Thu, 17 Dec 2026 22:01:41 +0800 (CST)
X-RM-TRANSID:2ee26b23eb3b38d-06762
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
Date: Thu, 17 Dec 2026 06:01:30 -0800
Message-ID: <20261217140132.17111-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f1ebbb11-0556-4a83-882c-b5890ce097a2@redhat.com>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com> <willemb.1b75332dc151b@google.com> <f1ebbb11-0556-4a83-882c-b5890ce097a2@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/17/26 10:31, Paolo Abeni wrote:
> this looks like net-next material, am I correct?

Yes, I will send v3 to net-next.

> Also sashiko noted a potential behavior change/regression:
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com
>
> which looks avoidable.

Agreed. v3 keeps the existing -ENOMEM handling, so only -EINVAL and
-EFAULT from vhost_net_build_xdp() change behaviour.

pw-bot: cr


