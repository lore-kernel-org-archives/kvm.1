Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232288;
	b=pB6V7u/TB7Hxii0x7TEv8M8H4kzvBMGOTByu7GNr5e919ZIYnwb1n6ye9p4QuIYItO4/
	 4Nd0Qf6A13RM3KPD3t45opYATWIX/T8+Kg0SsscG0mIjX2Urk8X3srYpb4EZEp1NPhZHv
	 xPos3llatVbtZxxaDJEvT1fzUn545uxMGi+1O9lkjyosEI7Gtp4jGmT0OCGPf8kPMJQPW
	 ytautG98J9WYck+3tjc/ec8niCgf353nCwEGnEyTPFAlI5PY6jLQfODjqAndICP2vKB2H
	 IgQLVhhilz3CfhElMowP2wLgtP7BXwBYoFDAjCXeUShCn/lyiPCRoNr/mMGHQEATY7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
	b=sBe0FQzKtO14zppASdBuA22edsPvwfpyUe7XHHfOOi0HSWn53bI3IkyLWcZBOcbpWH82
	 tEhTy+4oy4i2oG9udz70KPElOdD87+t17th7057KAlIFU2jp0U+W/WmUNNgDe5kZaZKfG
	 YtX51CnSkSmqRmCN+vNeLctKHP1nOfh2zg03Es+1KlKxkg53hC1/d6TeW6++8zBnyihw/
	 draXVMH/zXFaN7ZBp/v+nbcZzV5CtB+AElbeJwcoY6Tb1lXBlXeXYlqL9VF9afb0TdoJO
	 H9yf4eTO1mxrJu1mhSbbKcfRkMRNjOUXurkUGrpp3bOsVlezJOk5UkKh8h3ebch2vjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaDpOJgf;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2631606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 07:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2631606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaDpOJgf
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1545074a91.0
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 23:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232286; x=1797837086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
        b=OaDpOJgfk+TaIsNSWmc+rJR3+bXbtg3ko8usRw9gyc5daLUvkifDoz2eDtOWHZoRyS
         w83WJkYiNicXNeAzgpZxeWHxE/OYDvXBLRUvzVRrlQ32i/A3i5c3QhtjSWx2E9nYduGH
         eDm6qQZKHCgzExo/22wU7zKs5e1WAx/VF69trmpbzGC8Cv/zoBvripszUZs9/uv/J+XI
         kWjJStwd41b0VlMGlyjdcOM1Ns5hudVExCqYMuJ5xXHLcgKlu6DXmnO5Q9nCWBuJ3JCv
         gxZ02MpEvgZ8MuJQoiqOz2OqWoNrbP+huuV9s4sro556VGsqrY+MTimKGNa+YmQ1YyBm
         byrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232286; x=1797837086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
        b=NJWXGQqXW6wQeaZHoOJpTQT2dNtTMiHTC1NVnJ5VtjUC+KbfZRFXYa99CNHSIF/ZJU
         gu6k4Ueju+0DaLGnZYVK6dtj807bY3QjlmDIiL2hka3+2sSQlvJajt91GPfo00vSAGp0
         iXGtqIZZXIftH0N3f8hBdXRjeLmdyB3i++FVs2qPLH/uvWxm8/+aksbW1G6K14M4Hlsj
         rBD8l7O83gKYIVJigNkcRTFrioU9yYPAamR1iLK3kQqBYso31dqHm0ctAnuRCgF09dvV
         G6ivPC73/NnSHNNmci2yYvbtOyfv7pCd7CsA8a6ASktrFfjIkCvWZt6eQUpM7gbmCpiy
         y6Cw==
X-Forwarded-Encrypted: i=1; AL+hErH0kuq9kz7wf9SaSzqMPTRquIZxKpyVH7rS6S3mSgSDMycRLl/IyfamZZcIfOlWwXCN8b0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGaMyHpyUV8he8z4zSgWe3+30nJ/qF6E3DL+gZu8gIoTFo/43g
	VK/vNS8hAggM/9qZsw5LRezDte9SiYec4Vwik2T0qReNxufM2DrLsFgY
X-Gm-Gg: AZFdTZfDps70HSapw6NEIbWzkXTS1jASqfGDOaqDJhcKgesvhdkY/lnZ+mSQ+Ad3G9w
	z0EQsYFfy81ViSFTo6Oa38sx0o+4Vfh56aNN4oRSy3dhlvv5GxdEjB6rAdk2q5Wg2XePTjeGiRR
	rFR0YLOSoGYJzxhiKDVC4BZc9XfmV8NoMJBBJEwHZ6870qf7jHJm3NhiKYaj4uDkqh9Dlt0Expt
	+9BFD6fj3cVO6S6ynD97FwHz6a7DCju2TpMbfGSg/Fq399t9h0Es2L9HdM0xqEyF6aNMTYIou5Z
	hbOLUiT9SuC2nuNV/ZEhOl5UCjHihvIARBBM3EAB1Ca3SD1pNApGdEXzsc73lYCIkiGRZrPXuNo
	0XMiWqcYWT71fCqxBV/tGZp9qiELpiSm0f+T+8TSMnJzX1l+x5kJ9BUS2br8brBXsDNxYaLwTpO
	dLEAvgFJngDu/sz8Au9WPMkmI0CSDS/JABbf92peyVG/cvbVVOMy6Ks50pNRH60YHUbWWx4UNGr
	tVtnbH5XBLVbO9WR8ro0I9eycMgqaDEAMJqbW/fJV+rL2FLL7ewDcOnzglzsHM84Rg6ygc8S6MT
	WajPc1YZTAmh+3jpoaINheir4g==
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr3892757a91.29.1797232285620;
        Sun, 13 Dec 2026 23:11:25 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm15653582a91.1.2026.12.13.23.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:11:25 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: reject data lengths exceeding U32_MAX
Date: Mon, 14 Dec 2026 07:10:40 +0000
Message-ID: <20261214071041.14946-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

vhost_scsi_get_desc() sums buffer lengths with iov_length() into size_t
fields. vhost_scsi_handle_vq() subtracts the header size and stores the
payload length in u32 exp_data_len.

On a 64-bit host, a 4G DMA_FROM_DEVICE payload makes exp_data_len wrap
to zero. iov_iter_init() then limits in_iter to vc.rsp_size, and
advancing past the response header leaves an empty data iterator.
This reaches sg_alloc_table_chained() with nents == 0 and triggers
BUG_ON(!nents) while vq->mutex is held.

Compute payload lengths in size_t and reject values above U32_MAX in
both DMA_TO_DEVICE and DMA_FROM_DEVICE before assigning exp_data_len.

At the BUG_ON site, nents was 0. The observed stack was:

  sg_alloc_table_chained+0xae/0xe7
  vhost_scsi_handle_vq+0xf97/0x1857 [vhost_scsi]

Fixes: 09b13fa8c1a1 ("vhost/scsi: Add ANY_LAYOUT support in vhost_scsi_handle_vq")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..99246a4d1239 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1372,6 +1372,7 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 	struct iov_iter in_iter, prot_iter, data_iter;
 	u64 tag;
 	u32 exp_data_len, data_direction;
+	size_t data_len;
 	int ret, prot_bytes, c = 0;
 	u16 lun;
 	u8 task_attr;
@@ -1451,12 +1452,24 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 		prot_bytes = 0;
 
 		if (vc.out_size > vc.req_size) {
+			data_len = vc.out_size - vc.req_size;
+			if (unlikely(data_len > U32_MAX)) {
+				vq_err(vq, "Data length %zu exceeds U32_MAX\n",
+				       data_len);
+				goto err;
+			}
 			data_direction = DMA_TO_DEVICE;
-			exp_data_len = vc.out_size - vc.req_size;
+			exp_data_len = data_len;
 			data_iter = vc.out_iter;
 		} else if (vc.in_size > vc.rsp_size) {
+			data_len = vc.in_size - vc.rsp_size;
+			if (unlikely(data_len > U32_MAX)) {
+				vq_err(vq, "Data length %zu exceeds U32_MAX\n",
+				       data_len);
+				goto err;
+			}
 			data_direction = DMA_FROM_DEVICE;
-			exp_data_len = vc.in_size - vc.rsp_size;
+			exp_data_len = data_len;
 
 			iov_iter_init(&in_iter, ITER_DEST, &vq->iov[vc.out], vc.in,
 				      vc.rsp_size + exp_data_len);
-- 
2.34.1
