Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516757;
	b=0SAveanoIySPKf0QRG4mKVAzUwTND/Rek08rxqB8qcxXD6s5izXpVMPFNLuQUaE9M2Vf
	 yb2mEyQbEkqIg6kvk13DAvX3Cy5TNz6R6JgVLNC+LfY/Do01cGDypVxOhsjSja/wDEgYk
	 HVME0yx/wiBMVMX3tmzanAlP9NwEjqOodEe+TYcT6xskdrtqOYLwbna6PuDBi9L0/fhCY
	 X/mK973GpZehnwRb9ip3yYFMKhRXLJhGrUi4xEbD90Cem7u+Zgw/QI/BQyJdFet6xG+84
	 /K3Glju8GuaWZGgC18Z6u5uBhZOYyrdPHw2YZ9vN14gDqEa1OBxWuI69gMspV73GgRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516757;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UJovk4lNWQppg3DdsYGSw+wovdBz1H/z7cpIYU7D2hg=;
	b=oX6cMDLI6WYReJ42N2WNJfwsFKxwxH1RlWRMELeagWpcluqQs8GGLi1ULiSQ0/tjlo8W
	 WktIRtcDwZsPWn5LbuMvBRrW95hegEG3S21aRUZuBjnFoSGCLg9m02xmDSlYq5TgLg9c1
	 pBMsw36q/Ni4lkQgHrWIrRQRmpt2EbLHRHUWqIF7J5hAOYiIWYRpSgpHgPcM5IMOcL/EC
	 UVEOrQae560kjBqIt52MjBhumb17S4LntD8aQaHAdF6fda8A5/Vxge+oqG+r4qVLoo2LV
	 4I0KMlvgLS28i8kRW0s/a51IpcmAfocLZz3xOBSyiU+MB2K+4Fb4VB1iGLsPBboT+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D5OGWU41;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5572C606A31D;
	Thu, 17 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5572C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D5OGWU41
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=D5OGWU41JpOl+SnzUYT6D+31dk4gd+xcxNpLQmzYea1P4gPIrHpU9ZSl6RR/G/hcwNnjRdEtNCWmh
	 J4hZgbdIEyKuWckM7mK+GkxXsJHmVIRZWAhn1N8WCskE86ebWGB/MeX/8+E8JWxcbk+Si7y2z0crKH
	 klZGg2JUSFtgxVKc=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b23edcd3e1-bdd64;
	Thu, 17 Dec 2026 22:12:29 +0800 (CST)
X-RM-TRANSID:2ee86b23edcd3e1-bdd64
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b23edc5a8f-b7705;
	Thu, 17 Dec 2026 22:12:29 +0800 (CST)
X-RM-TRANSID:2ee76b23edc5a8f-b7705
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: David Laight <david.laight.linux@gmail.com>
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
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
Date: Thu, 17 Dec 2026 06:12:21 -0800
Message-ID: <20261217141222.17182-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217103206.556b7e76@pumpkin>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com> <20261217103206.556b7e76@pumpkin>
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

On Thu, 17 Dec 2026 10:32:06 +0000, David Laight wrote:
> There is no point using unlikely() there.

Right, dropped in v3. Thanks.


