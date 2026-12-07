Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679220;
	b=cjGsKf4jw9FPzaETxHwWv21twv89HvK62JTRFOdRVYc2biRREIiknXKTINauXyUQO6gH
	 5lTUP+w67ZJoaXlGeLHygismnCoxPSQWDyKUkavCHrzrQ0BlLrNvfy4YB2JJBwwpnyyBg
	 rFHwOHAg7QBv1Y5KtZBhOjSM7K+geTTiP/ZKZkS7HQbxDcox38Mo/l0ZAToMHvaFAdLVz
	 6m0s1eKfGRTE1gIIt/C85JKoXG0ISyC2LDFzP5b4ez0Fi7d8qqKf4nvk6v2O89IBLSdjN
	 WJuYh8CmIZMGyMRDQt4YvnGNT6ikO83YnHiYuVNmodUe2CEWtUek4qLV4jZZ5cgFSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
	b=IAud0HVizgd/KdkuWxknrTauecLQ1ghxERTkWe5SWIyKWO2CvNqlqPo0BZ731lxxF7qa
	 lC08IxBD+/ZJa2/xy3hOyCk2NnaLBqiXuOv+m00mZXpKABV8M2zUF0gHqH6UGlG6GXIei
	 YMW0Yu3b/dTu8hUvVOlknwJt1Nbh16hhdR0btyqFa7B89V9Ks3yRC+Bltya+MwPdh5mrv
	 f381URsQfgpiH0HoxxtS1GgGxT8IXDlshHT+w4TUFfCHOQih2dpC/8KYSJgelgYeFBCxm
	 tXzg8AY+3t/Rg0HyoMP9v4h0Jw46u2bp1dx0eNFtjvfFlE4DteYsB2OOF+3wAtsSSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IDgZ7WuM;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA67606A68F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 21:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA67606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IDgZ7WuM
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so5061079c88.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 13:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679219; x=1797284019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
        b=IDgZ7WuMSKf+kedylZrTJ08pnpql+QDPEW/M+PzeQ9m6A9JWXjTdJTtb8m+JnSjgkM
         EWdtxx1uamqkEOtbP3E7EF/NE4eoo4QWHlTE5gstt2K1RjcJFEC6zbCO2Ot8NUOMlliX
         YOyDnxL1SD5bdC6lSVSab+1ja9MYCsQrXAQtR6T/ygviDyHegnxNp9t8f7TwwlPjeWEU
         XGFPFSk/RmiMT0lQ+iY9NtEo/Fb7xwuXR7Q/lHSnd+H+SgGjGaKg6VfwpJiM8KYQel+0
         xltgNoY+g16y3pG0UrvSMHCZ2N/y9M2wJoC8A2TUOaSZLzPjHP6am61ou1/YBqu5r3y4
         1F1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679219; x=1797284019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
        b=XIl8dPz69sOzT78+BLWSAtpQGiwyC7UwC3rrMfi6+74QBFYcC7oOfM3RM/Uf2nOfA4
         xTwTxZSgobkWRAJbw7Upe7OL8R3d+n2qRo5pNhGu4UvFvAEpUEBNiF57nBFZCl7SN2Oh
         WLqZo+KTEr/ePJll/7+ObSSqSlZVeUjQ7BfX3PPSR52id2R5BvuE/CWrxthUlWZNIhkw
         m4B5ZDC1qFdELhPWQb59bAatbGD02o1/E3w/tQxxKeOrzNgXB/uwleEzMwb9TlePZjaO
         Gbcvqx6v+RWPx29LR5hXlOD5Ltn9z5i3a8RiSafYOtWRBBaCRXovPvKILhFQtTihF+j3
         DS/Q==
X-Forwarded-Encrypted: i=1; AL+hErGfNEQRZsCJ/U+tilz8eeS12l9CJUvnsFM2CvGzNUwP9/JKMh8onmIlfdLWPvrU1Ph1/Ak=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Oi+qwxw9MPdZDiHl0e9e4cotQ7SazhBtnpa/5Ub4YrCOViPeU
	krw3FgLDDRZeOpcbaKiFpwZwVLGNOpdVjtFoTPRq5AJe0CyH8aDS2Q+flB9m3uMK2KY=
X-Gm-Gg: AZFdTZeve95TGbfMGCls8ARP3ZQLPaUpCyqF0ahBwB5T1AorLVEJ9aaV32gANKkctF4
	15y4zO16Ya/14UxZ1J0JyPVtu9z/LR4OdZtvEbVJVIoIxLEl7pgmZg4klPz8+v+vFRIpDyRlD5a
	/xAXMYOKKOtIzXgzgdwvIK7vJ91tZRH6dAogr4/pgdKFPHQtcx4/3xWYcZQth+loVVc7C1lna04
	1q+NBjYMU3fwrCmrl8AGkX1i6lr9nLJRLKMeiombmuqAlhSfknQPw/Tb9oGj6EPF16YYPAU5pI5
	sF3rjKmSr99gBAT/EfIV/Ht46Qd37gIr4aVjeDSDDqEJZk/Xzprcia6VYK8UXYL2uEnkVZl3wMH
	JV/VBpwusbq5/NGFU4Exv5LWKTfaAuymuJF/X1qonUiBlzmmV4XGEtuW2rXD21TxMI9S3hLXD5C
	qmgCc0PqW4iMdAY+YMelgaJQGAHUqCL7+fzfmqwwNSZ5fhoITYrO6qXIHVROH+kH7sWNYvSVkPR
	STtRs14pX+iMUzDWogsvZlB46TlQEi1KTJtD2BdsJFqewlMVNV8vIpWHxgeLnoz4UK8PfW1PXpF
	KuF4AyCPLOQ5dSiD9YrOFsLUuLIJ377hiJLaM8pBwLHPs1Cqz6LY5Tj01x+Gt5UKjOunckg4Sy2
	LQEMYq0JfTNEgwaEx4C/8OBiC9X2sw1vi0DsheT7CL15lF43i
X-Received: by 2002:a05:701a:ccda:10b0:1b5:9c35:13e with SMTP id a92af1059eb24-1b5d7109063mr10467706c88.33.1796679219091;
        Mon, 07 Dec 2026 13:33:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:37 -0700
Subject: [PATCH 2/3] vhost/vsock: honor IOCB_NOWAIT for IOTLB message reads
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
Message-Id: <20261207-nowait-vhost-v1-2-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
In-Reply-To: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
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

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and set
FMODE_NOWAIT on the device file so io_uring can attempt reads inline.

Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/vsock.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 88a310390eb0..9dde015322b6 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -748,6 +748,7 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
 		       VHOST_VSOCK_WEIGHT, true, NULL);
 
 	file->private_data = vsock;
+	file->f_mode |= FMODE_NOWAIT;
 	skb_queue_head_init(&vsock->send_pkt_queue);
 	vhost_work_init(&vsock->send_pkt_work, vhost_transport_send_pkt_work);
 	return 0;
@@ -995,7 +996,8 @@ static ssize_t vhost_vsock_chr_read_iter(struct kiocb *iocb, struct iov_iter *to
 	struct file *file = iocb->ki_filp;
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }

-- 
2.55.0

