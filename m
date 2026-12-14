Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231895;
	b=ozunmywULuFZ+vf4v4tE2nRNJGzlPGqlJap+zcQBsgHgPuzl9+0VY7yI8P101F5hNbyU
	 e54nY+7Xj9qhhHKLuayIjZrZP4Mhar0ixgky0lUyDXxIFd2bHXK0ueS//sVnlKkyw/cSA
	 GhBaezRvOLOF/2bpwtL6BEj8hjKeslHoo7ZB7NtrawlxBelLob6UoiEt3iAJHJc+yzJSk
	 mSrViUvbo8dB0VBAOT2lDO2dR9GGg9bIPqazuTEdOd/u9w+Nw1Y1gJKCRoIU9Ur8uzi7I
	 XUOXgteUGz/f6zsghCvbgmdSoIIEYzsAziiKrHx/Npgx9e80+pHxZgvnGjbOJCb1NFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
	b=qGdauLLoou9lFWX6oQuAhkgblG9QrolUO1EbMqZEyfySQ+KyvqkvvpHV8PgFpxx5ZyTI
	 zM/TsCEaIoRXrwD1trV8o0zzO1/zgyFDd2M2pK1OoWg63+9wZ6WSlcubaT4R+BSunpeiJ
	 XYe745kKtUwcIMLEvh2AQ/RSca+qNSHBc+5+ooBbQ0Xv2fANpvcvj4q4yGIBXAUyDxxsl
	 p5wd+D9NfknzR36/z841Tn+V0O605hz+qihmKE7rc06XdXiVLRy+f2Jku/dP1S2kZS4uj
	 Bgr3GPNqovUQ9RngLvyshlYTNCyb8F/3z7uyVQ8uSlf6i2bEcJNO3vGS1uRRcsKojhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh+3OIxy;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A798606A32C
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 07:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A798606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh+3OIxy
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1144670b3a.3
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 23:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231895; x=1797836695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
        b=Bh+3OIxyJMMt5Bm/Q47J0BZ1KyxE4tKLfv3JUnJYsJkxBLm8Qui/dG1JKXAB8CwOVW
         yWEGIJlCUwPQC5YSREUAhoRrY7iqFI70jvVl0VtJsrZ4g6f1zV7X6oZXQUXmgBMboqqD
         uuZny5CEzzJ4fFV1z016lbgykqkzLv0kX6s+yFsu73NdNrycrO1guipI4Mt4zDVMvkFx
         h8RfhWONAKC7afWV4fvqApTMVBrqwJtdXn2yAEik/U+k7CMuOFI/SkwWl3qfcwfqtl3V
         TVJ5h9gMUDfdzcC1GlKWgbYqmbeSMAuHw04LjJBf8ysNToia/GJQnaCM2IAaKjHWhEAG
         X69Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231895; x=1797836695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
        b=mnhplGSWEN/sylm3RFgzM70ZaXme7TJzHCnpHctwBO9klCrwEHnuz6RMt0OewY450w
         0EDNcl3LpbR1Sadx3t/v7VN1/3w8LSP55SDHlJ1bqH6QmKlywqJwKaMo+ylAbiCSuJ70
         ddwpVHWjHluamGkAX2E4iqNmtVKUUfawxvIivPp28qCCm22eU1iBMx3RDTbakzHcA+Zy
         HFsdEczVOaFlC58R3ErJiZRgxkEEe/MIqV1tPF82Nbx+HX7F+WxU0XRTNEiVKwEVVWeD
         lH7df1opOhWN1UZnKiFt1grB1TPQO2EJn9MseGpr25Boz8c9Anl4WMQ5etiwLHK315K9
         PZHA==
X-Forwarded-Encrypted: i=1; AL+hErEWXFoFBRa/+rPSyED5KCRLuviaiCmzXy/rTIH0hggrD3ZVxmwhynnXAMIvShT8D+Jl9F8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUBY6PdC1dOniBbgl/dhsiaJzgDWoE5LbIKldYjDiczZ+0SUJq
	jBqpW/SAQ9ZO3rN26j5Ml8GidEyRQxSiy9A+8+x96oImOGi2XEjQjcTD
X-Gm-Gg: AZFdTZe8nfd9i3vHxipm706WH0fUzFdvEDmmoA9QuhPEvnRrgvByZutn5g4gfdERuyg
	ZIqAPLMsKYC8i2zr6xnoWoZjKyJsoM2tI9D5RPSZxHvJiJV+S9tVjFnnO/DVMRzrga7mz0juhZA
	j4cJVZSrAdNnhWk4E75gmW97uDkL6SSfoWJkIFt85VVgviklmQtiWaDWwDRPlbePo84d9juv9T0
	C/qYu5t0rjQ5Ay+Z+Muw4SpvBpKb1ilzNue0is7Nbv5iZA9zVGuD9Sje4/4wCziZKQHUuvcoF9C
	YMygb4mhvqcz+G85ZspeqK7vYzvExAd6pfCaHorYvZv13K6a7MNufj7V4T/w9R2lOFrZgt+UDLH
	hDMINt91B6bvEj6L+HvOd59IgPObdWEBAOF284YAsyxSsVe1pVQZYXPhxNqnlK8I7dMMRbY1jzV
	mdxOo1NS5+fG7fKqSKS19Em3RkMkrfDzHzuT7M/VLcNGuv1lMkSOzrMEGth9tyBR9jPHAJWjHBO
	v9YOmZLjQ8emTYIkQH4JDSr5cs7aapMTdbvqesKf1rmDV0Q4Zdw0mo3mt5Gzhm834gAiy4UlD9R
	Z7JZAPQol9JryNtB0PClQxEcwTAMT3XEM1M/+wXM6hE+5cU=
X-Received: by 2002:a05:6a00:b47:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e984bdcbdamr3985028b3a.20.1797231894173;
        Sun, 13 Dec 2026 23:04:54 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d93828sm2708449b3a.31.2026.12.13.23.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:04:53 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Asias He <asias@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: reject duplicate tpgt entries
Date: Mon, 14 Dec 2026 07:04:10 +0000
Message-ID: <20261214070410.14505-1-physicalmtea@gmail.com>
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

Different configfs TPG names, such as tpgt_1 and tpgt_01, can resolve
to the same target ID. When both match an endpoint,
vhost_scsi_set_endpoint() overwrites the first TPG in vs_tpg[]. Cleanup
then misses that TPG, leaking its configfs dependency and leaving its
vhost_scsi pointer dangling after the device is released. A later LUN
link or unlink can access the freed device.

Creating tpgt_1 and tpgt_01, setting the endpoint, closing the vhost fd,
and linking a LUN to tpgt_1 reports:

  BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
    vhost_scsi_port_link
    target_fabric_port_link
    configfs_symlink

The object was allocated by vhost_scsi_open() and freed by
vhost_scsi_release().

Reject an occupied slot before taking the new TPG's configfs dependency,
and use the existing rollback path to undo earlier bindings.

Fixes: 4f7f46d32c98 ("tcm_vhost: Use vq->private_data to indicate if the endpoint is setup")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..d2548a7f2f7a 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2121,6 +2121,14 @@ vhost_scsi_set_endpoint(struct vhost_scs
 		tv_tport = tpg->tport;
 
 		if (!strcmp(tv_tport->tport_name, t->vhost_wwpn)) {
+			if (vs_tpg[tpg->tport_tpgt]) {
+				pr_warn("Duplicate vhost-scsi tpgt %u for %s\n",
+					tpg->tport_tpgt, tv_tport->tport_name);
+				mutex_unlock(&tpg->tv_tpg_mutex);
+				mutex_unlock(&vhost_scsi_mutex);
+				ret = -EEXIST;
+				goto undepend;
+			}
 			/*
 			 * In order to ensure individual vhost-scsi configfs
 			 * groups cannot be removed while in use by vhost ioctl,
-- 
2.34.1
