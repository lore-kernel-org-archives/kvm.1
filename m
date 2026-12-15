Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304918;
	b=mtCnEV7ypBF115imZRksHD7nbvFavi9IjucEzupfzzaMoa0qXTkSgVwERNTrSQ4usHRc
	 Q5j9xraV80hHTstCfWnVBcwfm2ZOFHb/mYut2SnshIL6uQmJcc4i5SffWIYud+gCKcr17
	 2kYCSPR+TYXNUxtXjuAzrLYVsVc3aqSCDAlCdBcfbv1KaXzd63OmIWorrriZcXPFkFYSf
	 PgWfSuhRMFrhBQTtwG3JmEY8Qg/Gs1WdqafJjVY087iMhiLpBII1+IZQnnSZ4UHOzfhqE
	 d/RumTK+u1iIz+aV08yWZvAZ5Xu6xx/pH5ot9V4noQx8Z1MMjC/sO2xFoGYYzOB7GHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=recDgYsxrWHFJr6ulXTxC0bfCybRlG/BxditJdmmF7o=;
	b=jOaDuHlg+uyRnZ6ypUbpz1CCJl3i2NQ45NaidNbIjLtOvYIHqQrz+UAIp9Ghg9z4zS/T
	 nGPoZjVm43Bj+ZtUtQfODZ4u9NSWBwlfreDuQS7gmSy31FMk5jhPvNbp2ky7sa7QFb4DW
	 +Gz7yUj0PD3jdU7c20bfm4L9w63chyP6b3wv8TVIN6fNeYqJYGaGgh2M0nOlFCndRo5n2
	 IRtJ1UnR3k71qFBbrItSYUmuUdMRobvzfhMzJ1a4heIObj5SKP4yQhrep0uPlC3yRuPLF
	 t1cGuG3lnat1yswnRswCb0mtyMVWEcqNxs3o2nHUvJOBmXINdZ98VtK3vNE1tfyhuLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RWgH9Lbd;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55439606A322;
	Tue, 15 Dec 2026 03:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55439606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RWgH9Lbd
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3IXmP396958;
	Mon, 14 Dec 2026 19:21:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=recDgYsxrWHFJr6ulXTxC0bfCybRlG/BxditJ
	dmmF7o=; b=RWgH9LbdYg2CzP+/iwoNU0m25+9Nira53glfup3TWeG1QdVSfLPqW
	YsVXyzbJedhgILdQRO0uGiP4DWDLppahbKcykRgvyyhScaq1FUHD8Niu6oh90F7d
	XMegb+Geyekj+iCsrmFdH3vKCs9XxBGbmaW33/4hBGqiELtCl4EqZAQ5Vtxu8t5h
	dNKgyAmQ56WaLMekI6xLN+LDNq+kv1No1pkKOsbK0CrySEhqdTA0lpu9Poa1Mm3t
	R9vxcIvWJg+LGYk88pxOgNtNm9+e7EaoHWWe7ycD/paEezrfsznGK1lMPAYMRFq9
	pJPIF3Y9e55nFoMsi3ek4S68Is6kozKXQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhqsp2y1f-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 19:21:32 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 03:21:21 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 14 Dec 2026 19:20:57 -0800
Subject: [PATCH net-next v9 3/7] vsock: pass the netns to
 ->has_remote_cid()
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261214-vsock-guest-ns-v9-3-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet
	<corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Stefan Hajnoczi
	<stefanha@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>,
        George Zhang
	<georgezhang@vmware.com>, Andy King <acking@vmware.com>,
        Dmitry Torokhov
	<dtor@vmware.com>,
        Willem de Bruijn <willemb@google.com>,
        Eric Dumazet
	<edumazet@kernel.org>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <sargun@sargun.me>, <jlinbox@meta.com>,
        Bobby Eshleman <bobbyeshleman@gmail.com>,
        Bobby Eshleman
	<bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfXxhyeKGsomfib
 UyeqaZxBNB+FHBRu+DaRXtvJ7tYXgY+fqSDAN+JxmatjcSuuDD7qqe8E+ZC87PDAc/FR+8QW9wz
 Dmf4Nh/49FyGt/yoARNJYyo7g3XxGkc=
X-Proofpoint-GUID: GUmpZFNSpYDTJOoLEIYTB_GVjpH1ajqA
X-Proofpoint-ORIG-GUID: GUmpZFNSpYDTJOoLEIYTB_GVjpH1ajqA
X-Authority-Analysis: v=2.4 cv=aen0Dhot c=1 sm=1 tr=0 ts=6b20b23c cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22 a=20KFwNOVAAAA:8
 a=VabnemYjAAAA:8 a=XJcQsa36eN5O9Fc7FbYA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfXwdmMgRYYIVFG
 j15d8HABvjirBlIIr72W7dwFkrAXbt+KcrHwJFPTUr4yO82gt+hakoyXbKcarPlGZ6d6xU6iR2O
 lUsA/rmi1704EsytVfgUnXFqkLfVfT80VeeBPS8mOx9qcirMr5P4fWyV53e4SrX9Ug0qNc+cv9k
 JsCxM4hXebTNXnABau1ewmIfephIM7W6CMjogRBbDfmcQBtwkfWYDwCr8b3DXl++TEPwMMpEjOm
 tSVmx/Ei9B0Nw9cpfz/UPXSVclkRdfpPzeuATbbr7v8/ApKNVHobntnJs+zAsnKQvUQwBGPkaLg
 onwpd0PtYQtX/amenRKsxsIRNYwU2i3S1oMJe3jcJ8HHg8HIndl1lzTKQHryTdn28hnujBiHxn3
 n2S3IdLv22bTkCdUrW30NSWXTBWxEmDiGSoLDtqiBaIfPPxEPF/NxSJDkiEcRkYCTy+3i45Zggi
 GBzXRjeTiords935DFQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01

The transports only use the socket to find its network namespace. Pass
the namespace instead, so that a later patch can ask whether a CID is
taken in a namespace without necessarily having a socket on hand. This
will help with avoiding CID collisions when devices move between
namespaces.

No functional change.

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 drivers/vhost/vsock.c            | 4 +---
 include/net/af_vsock.h           | 2 +-
 net/vmw_vsock/af_vsock.c         | 6 ++++--
 net/vmw_vsock/virtio_transport.c | 2 +-
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 03a3b833640d..6eac43e8514c 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -92,10 +92,8 @@ static struct vhost_vsock *vhost_vsock_get(u32 guest_cid, struct net *net)
 	return NULL;
 }
 
-static bool vhost_transport_has_remote_cid(struct vsock_sock *vsk, u32 cid)
+static bool vhost_transport_has_remote_cid(struct net *net, u32 cid)
 {
-	struct sock *sk = sk_vsock(vsk);
-	struct net *net = sock_net(sk);
 	bool found;
 
 	rcu_read_lock();
diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 0ddcf2325ba5..2a70b961cb45 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -184,7 +184,7 @@ struct vsock_transport {
 	 * CIDs via the hypervisor (i.e. supports the fallback overlay). VMCI
 	 * does not implement this as it only serves CIDs 0 and 2.
 	 */
-	bool (*has_remote_cid)(struct vsock_sock *vsk, u32 remote_cid);
+	bool (*has_remote_cid)(struct net *net, u32 remote_cid);
 
 	/* Read a single skb */
 	int (*read_skb)(struct vsock_sock *, skb_read_actor_t);
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 9c84085e83b4..72647fd05023 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -633,11 +633,13 @@ int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk)
 			new_transport = transport_g2h;
 		else if (transport_h2g &&
 			 (!transport_h2g->has_remote_cid ||
-			  transport_h2g->has_remote_cid(vsk, remote_cid)))
+			  transport_h2g->has_remote_cid(sock_net(sk),
+							remote_cid)))
 			new_transport = transport_h2g;
 		else if (sock_net(sk)->vsock.g2h_fallback &&
 			 transport_g2h && transport_g2h->has_remote_cid &&
-			 transport_g2h->has_remote_cid(vsk, remote_cid)) {
+			 transport_g2h->has_remote_cid(sock_net(sk),
+						       remote_cid)) {
 			vsk->remote_addr.svm_flags |= VMADDR_FLAG_TO_HOST;
 			new_transport = transport_g2h;
 		} else {
diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
index b39c001260a9..1ddb6839a8fb 100644
--- a/net/vmw_vsock/virtio_transport.c
+++ b/net/vmw_vsock/virtio_transport.c
@@ -548,7 +548,7 @@ bool virtio_transport_stream_allow(struct vsock_sock *vsk, u32 cid, u32 port)
 static bool virtio_transport_seqpacket_allow(struct vsock_sock *vsk,
 					     u32 remote_cid);
 
-static bool virtio_transport_has_remote_cid(struct vsock_sock *vsk, u32 cid)
+static bool virtio_transport_has_remote_cid(struct net *net, u32 cid)
 {
 	/* The CID could be implemented by the host. Always assume it is. */
 	return true;

-- 
2.53.1-Meta

