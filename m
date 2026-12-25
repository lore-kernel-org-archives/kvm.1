Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241967;
	b=0vh9Mb2YE6ujU/d9ryERnG78J0jNS6r75LMaEsyo4ToxJyrL06Yn7lJzCkoNoRIthpTU
	 dSSK0Jx6wViq5SdUY51HkRL0NUbFTtNYN1HUvItvp7ocRlAOsR5bDx98rrEhQQIsdR6I4
	 Zr1LtYwJYdZzZJla3r4QkEBMWAjy1OpOgIrOHuaXexZKgpD1xG4lCBvEULh9sgsa6v5Qf
	 RSdGtPx4/dpD8BCf54XES5yofrwlJU5g5mPCFSg4htzdGIP5t9nY38P7+qBh+yWI5m2V+
	 kKJA2plfA2Twd0hxS+p9mQyE+sX5nfQuSnzYAvFmEUN+qPp6oEnegugJZHu2sdBSDyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
	b=i0I4pRouF+l0Asik8IYDgUOo+ZdxZGkudgWJR1IfB1eMw5F+VOwddMtbu8GCkjU3r/zE
	 YEYO+TxK6TAHoetfK45lzT9hg3tI0Up4dpjRu1wQwcDrgQULx0dWYjYz9Ngw5p03fuf97
	 2mhpILXwvhndymSaJvATP84ntxjWjgHMJ+b48AXPwJe0n8Vy8y2kOz+3adrKgDYV9Mfv1
	 NHLX+TRyezV5yhm8VhNAd8ygcy2/CO2EKh/ETwfP3FeYnuOJDoOlzefvOUKLGT1q0OkD7
	 qeMh1GsYt4VvJi4wcWr0YeNcy8PLHYa2Nh6iBsw69cSHrmAyzXSyt6Hadg01tMVoP2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=BTQWqAvl;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FDF606A31F
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 23:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=BTQWqAvl
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b098d8ce5so279281185a.3
        for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 15:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798241966; x=1798846766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
        b=BTQWqAvl/D/8HZgBlCbmaCO0YqCPz9HFITw6e2nkqH5NuQTqfIrcnLUKGpQOqHpT9O
         +p3Kn5oEnnVndpZwjX8Q5+BuSjBUfgFZKMknTjyaEKQ8Bi6zJ12kjeOWa2k4OjAWGZsK
         I9b8yQIwgK2Uy/e58svvahHAoHLcIAxM+P7v9EPmTedM2YEo+L0KZlEKmjJ5OLlpd6UP
         d71ZKtn2YS8yxfOK1AXKtATJ9D2cDCGA+Ms+SfU9ZnRP5X4TAhR2KoMPLbQ0fFKPbFgw
         D2+vFLMfYiAz/p7HfUUVB+WaUZfYaYBvl1tVbsAo5jFegxSxUCGWddtns76c+2jyjPjz
         N7UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241966; x=1798846766;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
        b=F1y6e2na+iRefzhPViCg4UQ9erSDLtT1040KhmuPGQrKu00fO+qQ9U5TKbLvMds2vc
         OxIZLp2hdUXRnAnzSAnR5LYlLYmW+T3uy5Qkbbxufy1VTJSfgP4oaYoOJWOEi0GZ8HHa
         PKKJowr+hslWM7To7Urt4yNRDPmkWF9TnAI0cdjGAPQscyoij+Mx2EYhXcykBZnwa314
         ePYX2HHGehckDmRVZYud5+5S5vYVk3uqwmzzqvV23Xs6EJ+eHcftfuLmxQ1tyK02wQTc
         XXAqxgLYSEqgTrL7n9E3DPJKG6fiu58iOo/0enpLTKZJ/f96hECV5kRuEUJ8sRFdZsCx
         LfRw==
X-Gm-Message-State: AB4q+uECbgfIg0kHFJEf9cZLcpeziXffPAnYebZf4OhgOocOc5jNyQIr
	+gyQ2R1pgNpCfLkm3hT1wArmB84C9JY+1K54d3KQDZ+5uKXH2es5dSrQWAymw0CwDl4=
X-Gm-Gg: AZFdTZc/JKewFj2P8gE8ED1qaqD8ncZmua2PzVyDjiFXOIKk1/vazlp1J1cpiQ5e0mb
	NkKtcmuBQCxVqC26H4wbhaHw4hIP96v4YrJzmzCW6UnBIfOSUYt4i5ZE+kgi9LZUB1Uec+SI/Ws
	dioANzb4XOjR8irLKx2+YvHkOJLTcGG7aoDej7TuRFlFCIhtREsVUOqELny7YF7dNMjeH5Zj/Jx
	TXn/4S+rcJNVr7KeyVd2se949Q7uayJPHLhGvyqk+HbSVaEzNq3o3+1ohl7TbYrYyKl7wen51Kn
	oN/GOsvX8HpKKwLpOtppyubp0m+qZaBsdDFD85kb7Gvl1QFyOUC1cwYKDvR/zEIZrrZjOUw1CxU
	AJCaeKGBLZlHj1Y6aIIKmeB/9qSwzgrbvGBQRtBA8iF5w2+KHNjgqcIwGxihMy6KgUQIPVV5QBd
	3KaJpsDwMLbhKet/hjfUehy/NDsqWYFUca1XECd1NR3yujf3ah2QBKRcVzp7oYJmP5QjuJ+SKNz
	QlbR/2VnCIPKI9XNuWa7V6pyTr7BYDU001sc7HiiMHjyipSoTw6BdQqPcV248Xw4ky4GFh47nHc
	aLcuL6pykwTKUrInD8Xkg9pkZ985QM4NVSbkq3QJPLF992upvWdhMJapmkVoqvEdAfeAjOO+6ye
	0wAIlck04XpkgKYlNx4+SpMg=
X-Received: by 2002:a05:620a:aa01:b0:954:19b4:48c9 with SMTP id af79cd13be357-9562d278f5amr1902362485a.13.1798241965885;
        Fri, 25 Dec 2026 15:39:25 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952b4454d0fsm1501255685a.22.2026.12.25.15.39.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:39:25 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konstantin Shkolnyy <kshk@linux.ibm.com>
Subject: [PATCH v2 1/2] vhost: log all IOTLB segments of used-ring writes
Date: Fri, 25 Dec 2026 18:39:23 -0500
Message-ID: <20261225233924.76890-1-bugs@stellman-greene.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

With a device IOTLB, log_used() stores the segment count from
translate_desc() in ret and then reuses ret for each log_write_hva()
result. The first successful call sets ret to 0 and ends the loop, so
when dirty logging is on and a used-ring write spans more than one
device-IOTLB mapping, only the first segment is marked in the dirty log.

Keep the segment count in a separate variable.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: cc5e71075947 ("vhost: log dirty page correctly")
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Reviewed-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: add the test Eugenio asked for as patch 2; this patch's code is unchanged.
v1: https://lore.kernel.org/r/20261211142519.94248-1-bugs@stellman-greene.com

Tested with patch 2 on mainline a79543c10b20 in arm64 QEMU/HVF with
KASAN: the split case failed without this patch and passed with it.

 drivers/vhost/vhost.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..2fa4e8a46a41 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
 {
 	struct iovec *iov = vq->log_iov;
-	int i, ret;
+	int i, n, ret;
 
 	if (!vq->iotlb)
 		return log_write(vq->log_base, vq->log_addr + used_offset, len);
 
-	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
-			     len, iov, 64, VHOST_ACCESS_WO);
-	if (ret < 0)
-		return ret;
+	n = translate_desc(vq, (uintptr_t)vq->used + used_offset,
+			   len, iov, 64, VHOST_ACCESS_WO);
+	if (n < 0)
+		return n;
 
-	for (i = 0; i < ret; i++) {
+	for (i = 0; i < n; i++) {
 		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
 				    iov[i].iov_len);
 		if (ret)
-- 
2.53.0

