Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803146;
	b=oQyS9H4AAdvJEM4oCv8GdRGfsIys6ydfsI5g5t0uxf37EhQKeS+MwiieD+RAoNu9eoXE
	 7UyiCCqnlbAC/IIMqe9sTShUMKEY1/VSzNVl1POJwpKHlCRwzO7ocfIiKKaTdaFeLGsO8
	 goiysj9eXpjZMDKWpw503POVsI2aAP9H17qj2Vsu1ytdtog9kNGWC2gwFSCquyhrfEx/C
	 /fowHCenR5RcrKhDChNesYXhPKjeJyC8fX6BkR+935Yj3iaEPlaL6exELPZznYGX9tNpq
	 b9fc2+r00iHRMjhE/IlCaVmPXxl2mlZZ/ZtRxlQ32xDiXpPYrgEEyP8D27LL5/UM7hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803146;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I+WitbiQhLnipCkgAX1/Ur7+NNRGIJMfCuzu33RMkI8=;
	b=c2lFqOWg2Z+ScTRBNn2Zao6LBdctaHM4HYYistn6gzEVTl6aZhBjDhKoQqIKFtTB7CXQ
	 Pl5y2S8v4jXQ6RD7ZNaJq/ecNGI7nM4oNwgODP6tGfSfa+p8iTaDXHuO99a7Mpiu9bUSb
	 uG7NaanGlheSPKNqQrHOlr1n3GzWtrVUaYimdPw2TcStANcbwDP0YZeiPLJFqEK0fOmwt
	 yD85S6GRmYce9k2U54vOaPWIkq5w0cVuk41X6gJTPrqp4cZHNmsO+Sv2PUJaZDxUDvKc/
	 4JBVnMy/gPKp4G/DAuwFkOERDUnBw1WvXZXY55giKV4Qs2M2XwvTMs6AUkTMPhFXb+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=r++D3dqv;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 460DD606A31D;
	Wed,  9 Dec 2026 07:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=r++D3dqv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=r++D3dqvtETfPG4WtvEbZsMPjcoSgS+Ia49mSqBQ0UDmNKEXRatxyIlCxwVVtJ5Bk/15u7zcetDUT
	 0Fh9hXUGOrpeRQdZmgjMJVm92F1Dm38nSHpWg9w5q7hiK3XdeSl077Z/T87WUr8/kISev3cHCE0cl2
	 5bJO14NJKRENSQb8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b190a3f66f-6fa5e;
	Wed, 09 Dec 2026 15:58:55 +0800 (CST)
X-RM-TRANSID:2ee86b190a3f66f-6fa5e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b190a2fe0a-4df5d;
	Wed, 09 Dec 2026 15:58:55 +0800 (CST)
X-RM-TRANSID:2ee96b190a2fe0a-4df5d
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
Date: Tue,  8 Dec 2026 23:58:38 -0800
Message-ID: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
e.g. one with a bad virtio-net header, is then retried forever and the
TX queue stalls, while on the sendmsg() path tun rejects the same packet
and vhost drops it.

Drop it in the batch path too. -ENOMEM still falls back to the single
packet path.

Found by code review. Tested with a bad packet followed by a good one on
/dev/vhost-net: the queue stalled before, both packets complete after.

Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
v2:
- Drop patch 1, the oversized frame is now rejected in tun [1].
- Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
  vhost_tx_batch() call before the drop (Sashiko).

v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
[1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/

The issue was found with the help of an AI coding assistant.

 drivers/vhost/net.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645..438a0ef11a75 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
 			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
 			if (!err) {
 				goto done;
-			} else if (unlikely(err != -ENOSPC)) {
-				vhost_tx_batch(net, nvq, sock, &msg);
-				vhost_discard_vq_desc(vq, 1, ndesc);
-				vhost_net_enable_vq(net, vq);
-				break;
+			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {
+				/* Bad packet: drop it, as sendmsg() would. */
+				pr_debug("Fail to build XDP buff: err %d\n", err);
+				goto done;
 			}
 
 			if (nvq->batched_xdp) {

base-commit: d7125270506fc835861b11c289d2202fea9fc777
-- 
2.43.0



