Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466639;
	b=w/YDZyj6Cv3lldiOklzFXhvCCOpGHKAmnNsFWhFNOJVdUQYXM5gq+pYu/oui3dlH8+61
	 3zQFFzH7tnSsiyeNwBiKKdwp99crdP9JubQFZ3qKYlGIzKZNRp7mxxWXbTnXWj5J/pYAO
	 JbytIDg0hnjKxjIEVoyTrGlVENtYa0GwDMc0fXcnMkYYv/pLXFmw6+JBGLsOhDXnA7wRm
	 C/OsCAarjtlb4xupHbJgulJi0VPL3u0Ihd6LvY+xRGBGYS0hiHxMQXlZziOBeIPz4c0IY
	 DdfY0vAnxpSOGHEPNnXyPtJ+RaPP77Vm6P1ilzFdJVC6+4OzqLid9qGZDPVV6v7v7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
	b=KaNPnpT+k8zwldUQqh6B3uBqWJFTbfjeUTc1ySgtB7I6gup9C+Y9ZOFiMJRsvT2V6VtG
	 R/aBJQoZRvOZl9bE/48frqfxBZeLZMfMqDUQDKSu3qGAAy73UW53C1WzeQRwsifYoKQfv
	 5gaPJcmRkuVvlc7CXgCJwo+df4O8ZaJfUp2SE+L3n1rxScSyvv4DJOHODlZ5D51N8uK0v
	 tZJpzYQMDdEJLMT9fwOpo8atmFwkjVZRFBqMvkeGfXm8wXMyeULAudoaQ94jabscAuOEd
	 kPJcssHTchZMJ71AHy6vhtliquFsKhEoYU0Y1F8KgZXU1/yzvqMOKiTRZ/nEvMLLhgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L38OCnQb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7F1606A683
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 14:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7F1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L38OCnQb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso44888415e9.0
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 06:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466638; x=1799071438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
        b=L38OCnQb+eXw9Xxdha1Sx2NAwlhX9PU7kRsHJj25aDaVmfwWaDHjHns8+jm00GTZit
         vT49i5bJ3eroU5RkrDhI4GGrUHvpdim/VSH1z6aoLrixaPlGkU7DJRLBYP8gkzTK2sS6
         Nuqk/w7+ELBE+CatgA5UB+k3nX0TVEh8PtGqm9ztbaj/7zI5G3+FqMskggOqBW2ZqPcC
         hp8zPVlvC04ENzPiDhoFPoOO70x/SJYqqavCLuoNJnbz62Nc2CdyhPDniEPIa/EkFODR
         YEBPVoSScDM2axgg6WgEVagWz23QwOLN+fsexapm50VqCnvw30SqVO5XrdmcTKIr69oU
         MSag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466638; x=1799071438;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
        b=bETYoo4+HD2k4lJBF4MNWfZ8P8aUkF/PUSO12j1WVXJVC+maHWGvI3L9FJyAULQLj7
         RMTO3XlZtXeKiDqFSAaZF97Zp77zJYXyuL0B6GwwllpsdX7l6p4Ss8NEBeVj1KO3Ufev
         xUfol04TsLPQoO0kP7MUbCGhjcnk5yZLs8Byw1RUve6Z3bo2i9P3iTZ82Uzh1QP1TlVS
         zaAMFaTwzf5+KvQ24C9HLFctsKki9t0OOsncSnX6a1bhE0lJ0BP3SbCii3hdqG7ear5D
         1KQ2HT4wVnftjryqDVO/ZknuD889DN2cYyHQqy1P3rctiK3EaruiHSe2Zl5n81ExtU51
         mGCA==
X-Gm-Message-State: AB4q+uH2ajS9qcFVZYDJWvaRUPz8JJ6Bj/yv+uwzB/IYiiUXZgy6ws66
	0C1S+wLd9hAkCgHbxhQ1c9g4/NIDjbugV7vLYrN/4ehu5oAfpo8yhW6u
X-Gm-Gg: AZFdTZdXZhpmaE2HCHS6ROzutuxOY4RX+B2rbfJcPzu2n5VqUjb75J99hcEIlJAC4Tl
	XoGzONiegC86lSsT6E8fBxsxuQlSmZAMpXcaz0bTzobC1p4aGBgzUyeYQA0SPXJyzDMNy32N4ZF
	It7nHiafgZtPY7uECXEEG6PvPQ6DVthNyIx2XPR9pqUz56IcTgdx47GgfzV8r4DhQ3NN5I3LI6X
	kvGPAnlYuxGjDUsj7l4rR4LcQGBuNYrPn0jcPupa632IDQZB+dxmFrodMj3pqPcZ4dm7ybHpsL1
	Nq8BPjpMcXfiHQgJy5LW8WgNFJ5dz974wLUDzkDqjRs3292uWhN+x3bmZqiL3pWveibuiSe2kOv
	wzNyl9PYMB930uTEwvhcBHGrSw3GkQD5oSDDGDB0Kd1ES+u8iKzDK+pvWlS1X4PO8k0DHrBrcHi
	JkgQ+ZfrLhg+9+VaylMucmjkGpfdv9uWa9z0aqUaVlzFlzvOMhAgBa5I/n/kzsBdBJFHdN7JtAa
	/XIi/Dyukpsbea51lX79FDsfiaC+swGQqGa0AftALY/cvaqTzJOeZF9we26bTL5ENLjVDQQlW77
	L97t5qKnaA2ea0Rb+2zt0zllOmko46jXAVx8MRZYYTk2lbcP
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr328695165e9.14.1798466637628;
        Mon, 28 Dec 2026 06:03:57 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm320976525e9.2.2026.12.28.06.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:03:56 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net] vhost_net: do not busy poll a virtqueue without a backend
Date: Mon, 28 Dec 2026 16:51:19 +0300
Message-ID: <20261228140258.290752-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

vhost_net_busy_poll() disables and enables notifications on the paired
virtqueue without checking that it has a backend. The ring addresses are
only validated when a backend is set, so vhost can write to a ring that
is not in use or was never validated.

Skip busy polling if the paired virtqueue has no backend.

Found by Sashiko. Reproduced in QEMU with a backend on
the TX queue only: used->flags of the idle RX ring is overwritten without
this patch and stays untouched with it.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/vhost/net.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f76..0be4981a344d 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -566,6 +566,11 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
+	if (!vhost_vq_get_backend(vq)) {
+		mutex_unlock(&vq->mutex);
+		return;
+	}
+
 	vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
-- 
2.43.0

