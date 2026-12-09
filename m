Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808993;
	b=5MVW8XT21MCyAsiQp5c+oW1WFMY/OUN1KCi17tWCX0Cg4G4BPNWDk5zsjUlxvfxbUfEb
	 x38/healTtxXDpLkiGRA1pKAoCSGLaF6yavJdu8W0V+oHeMgkQVDPcx96Tg42vPUVMcd7
	 KNSQ+O0k0NKI/DbDe2oGhOC4Q3POBxRbZY/IQcwKtmn1JUvxUX+EL88pBrmwQsPAQJmXj
	 8lvMwXxOohWD+La84qZVI8k4R0zq0lcTtjFmMVkoHVkIff4f5s+pjqxREvYiJ9WCa9GKU
	 bry4dv52/DwWywCRyqGBsssqFhrEYCjhUGsMh7cvXlB33+qE8IfSznyEg1ftXjTmNRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808993;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+a+evR/nr2TF4FwHuKFIw1Fz4xXnCzTInF5yH5oWjy8=;
	b=oOTE6DtiPzB+QhXaeadTN9cobbm7nXXaNVciYm6y6cQHjJfB6bvYwR8ub5YlOXV2bfmq
	 /FQr0X3o1bpY+Eyva0o7U4XmxL9rbVNvEbqPJaJTJD6NbsswvQMcmTh19O/9PV1uA0LmD
	 pg3f4U1z5+zFgsTZBIl35UFcnRS2zdAes1VexFA6l8N+RpFJ3HAJAM1Xc6dJxPnLDjUo6
	 vOs641HXJPMUMdp/JoVUySZwQeyWxyPR4U38LdS8YwrWRoeicKZmj7CIb9ol+yOws3GD5
	 /7EgiodQzirJlFFXNHAZa5nmhDsMWq3Opj7IqSXFHtMV+GO6azZnbEIIqhFUDV8tdfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AxcWQqrQ;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32493606A31D;
	Wed,  9 Dec 2026 09:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32493606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AxcWQqrQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=AxcWQqrQ8Kj/KSVDzwKTuZ7AEkNcPqlcoidxITEq1+FRXXVAeOl8SDZTx6x6awfF6uJ9AeyigvqVo
	 MvtzVvMKM53ur/VFtjNqWdNHWit9lWNlWSv4IS3x/mf6IfMAF/pShbZ29bY6OQJrRpB38GzBcvtc7/
	 liOqd4wPifisQAM0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b1920c4110-9ce2e;
	Wed, 09 Dec 2026 17:35:00 +0800 (CST)
X-RM-TRANSID:2ee36b1920c4110-9ce2e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1920b994c-51c61;
	Wed, 09 Dec 2026 17:35:00 +0800 (CST)
X-RM-TRANSID:2ee86b1920b994c-51c61
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jiaming Fan <fan.jiaming@hotmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry cannot fix
Date: Wed,  9 Dec 2026 01:34:44 -0800
Message-ID: <20261209093448.5431-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207085801-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com> <20261207085801-mutt-send-email-mst@kernel.org>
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

v2 is posted as a single patch (former 2/2):
https://lore.kernel.org/netdev/20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com/

pw-bot: changes-requested


