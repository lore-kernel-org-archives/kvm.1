Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841354;
	b=2YxPrK+CONFiglB1eo4b1HnSPM0VF9HdBlrKyAeU/991+uVpcc7jGpwkpXHSJ5ysA90F
	 TqILrWGTV8PPRhd3oMl6YXR3zKuiZPG0nrLq6ICrkc0wHG9uwcWvSw2YAfchcieaGuurI
	 m14qfJfohoOfK/yvNjWuOFgkGBMzAjD0ibraE3dj3RUJROLib6glsGQNAulFeJT4EAtjA
	 uEbjCiesYhF+JI+ycMj3kajYqxQPC6ic4HbDWh0g/ukINGmnjgRbBYHfjdkauNSiiOE8p
	 0qE8kV6uC5dkUsI0IpCNWz78GctptzWVI+EfCkUQUbrydpgUpb/V9dyEty++780xIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
	b=gX9QZGponJ1D4/UiHt6Crm7ejmxYo5IdirMotqx4cpY/SfMjxmnQkwBNmirOV4D5ZgcQ
	 eRr8pRCbzN5wFvgnSRXXPW0ntEmLoM/NvIkBaiUmj7zMN1suiFV1iGevyzIQ/Ouaz/Gdn
	 vMwh16jvjOH9jKRMXJwE6CAxBuGeuqZLHH/5ypq6lJkO8+yfMYg00E1LObscVoDmXuzIV
	 dPnaTft53XzsrLI44d1+6wvLWOiewrlhIvdWd65RbsLugGaESuwEK2kIx/JtPXR4tiu/q
	 ktwCjX2S7ZLOEn0QopPFjNODTRXFY1Mh5JqYXr6KD79sIqKKUhzuaajy0G31+rtMnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=U2bAWeGk;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFD0606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 18:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=U2bAWeGk
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8643d995067so550018a34.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 10:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841353; x=1797446153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
        b=U2bAWeGkh/lKrBfcv+KI/IPpdOqy+4RetNKn6ATG5wGVAQonAfmfvwT1Mz163r1o3g
         2o19yLWIB6CfJzAh+LCxjUxLAJXqWJYLTk/5eutI8r7jv1IH06sC4U0fBJbZ8wxwyBXG
         +PEG16CsnYvn/s4x6nbXDJMnw0Gg0jIvmhNxvJVr/2u0GSubw+P6dnHNuFNxeGJGrntB
         KD8U91DEbtwWsWjmnL6MAZqFRndCwPTemlnC/uVExFCpVkVyHyMPBjMxCP/N3l7LMJwb
         M3P0L/xeZr+gchl/RHgBzove7zi2mZ12av4bBD+xPQ/ztDj8gqL3yOTJzJhNGD3CSYon
         P0Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841353; x=1797446153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
        b=QrZERlxTToh5ItUYBd3deonosLcvgi+f3Cjk41RssCT/5pP0uglVlNNH/W20mbBMpB
         FXeklZeP06mTuOiNue0xUGo47W5oP+JPW7WoN9tNyf+BHsaTg3vKbVciG05OWOszqb0D
         m+r69WT3oRWnOsF7CfWI+25jI9j51wXPpreWjkPxiTcknBOhldt1PY7+6O/+7evwmsxE
         ElfI8iMz1ePWYl8HccNlN9zzKVEH1piV5iIX4jgTn+c7L+gJhvc0Mt3r1SPI54/Eyi7x
         oQdG4/seSqlF3Hh9Fbu8R2BqO7w6HNS37z4xtIcuovINZqd8lkqhKfUBNMmsAR9JWTJ0
         PmRw==
X-Forwarded-Encrypted: i=1; AL+hErGCMYfOS+ieAdYDot87gN5fnoevOfxclSYp0maCzN6fVtSZLEvu2NqFkhLnpTC0JM8l48c=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1lsCnO1XjwJHUgNsM3zXNOqF986l7NOZZUJR2/c7vB4kMB8nP
	/CsQ/E9IzaEA6iEMrPtutcG6GZJs+vkFRgrqq3CyDjt+iPWrTU7JareZjjEjgV3lI0s=
X-Gm-Gg: AZFdTZe/AlNsrPjo+aPOObRXCtgHjHtMUIqzf1n2SU1/yIazwBSPtB6XUXuRgMS2gZi
	uGjk3hx070FO3mB5aJ1QA+xYexiahBhSgxnLeO0Jee9fykluHygVwvkXvWyqoNw3imxv11yjy2G
	QoLrUVCGEjN1u5yAbGHIUKDnNJZgZA/5TO+oaJWdkYD2JJbzIigDPusD6WzCzZYlZhr7TU6hVhM
	C3WMSj1RMg9hMENhfzfV+p9IH15upzTONnJe6bpqNx/MVeANGMufUsKmgOG49DFjFw70JKjJQFF
	VcfSOAdMraJhc4t67PGYvZqnSEiHlT69SzA8aPEBsSp/VdgqmuTOWXz+KNS8VS/3a4cbP3NATqZ
	UCOhaudbIt4Suaz+OjZa4J/NTaLJCywUc8u4zx/blqeWG4y73RXlT3pA1olI/uKrLTGOYRJYk5g
	q0IZe0TYMOimLmbuScek/iGWww2NRTIxClzc6dmHzEw/wB38ZUDFinTcot77Hya8id+qBLiI3ea
	jusAxOZGwSNjTmjv+wRxEKvRdl8N0Z+dID0RkIyvCBKKoSyDmWWXE6eICbaBUeylKQHhA8HnYUf
	HjwRbq+0jB74YZzGueqbNsTQMisHsI9uCGCobE8CUQNnzQK8FNM5eOCnZDLJyMshvlBAFB9Uufn
	5+N+toc5tOKbSD0y2vYekfE7RTco4x3Rz6p3MWs+jP7L5hRnlh0GJDZV9mPz8XFCmikuv
X-Received: by 2002:a05:6808:4f07:b0:573:399d:d487 with SMTP id 5614622812f47-57f93e7fb1emr2718327b6e.65.1796841352908;
        Wed, 09 Dec 2026 10:35:52 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:49 -0700
Subject: [PATCH v2 1/5] vhost: report the IOTLB file as writable in poll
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

vhost_chr_poll() only ever reports EPOLLIN, for a pending IOTLB message.
Writing an IOTLB message doesn't wait for anything, yet poll never says
the file is writable. A caller that waits for EPOLLOUT before writing
waits forever.

io_uring is one such caller. The file doesn't have FMODE_NOWAIT set and
isn't O_NONBLOCK, hence a write is only attempted once poll reports the
file as writable. That never happens, and the write never completes.

Always report EPOLLOUT, a write can always be done.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/vhost.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..9f145a9dc7c4 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -1790,7 +1790,8 @@ EXPORT_SYMBOL(vhost_chr_write_iter);
 __poll_t vhost_chr_poll(struct file *file, struct vhost_dev *dev,
 			    poll_table *wait)
 {
-	__poll_t mask = 0;
+	/* a write never waits for anything, it's always possible */
+	__poll_t mask = EPOLLOUT | EPOLLWRNORM;
 
 	poll_wait(file, &dev->wait, wait);
 

-- 
2.55.0

