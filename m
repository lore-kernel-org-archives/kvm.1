Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999120;
	b=n1F/iXXmJ+f3fPiWf9yBbfBrUIal+idHMmFqTBxBRuDKH/B83+SdCCKsSY+5hk5YjeXD
	 3aej/WMeXW0h3SO2tQmetPCtL3e0qOrDvwj0XyvoCEqcAchfowBJqnXTa0tSTDCGBohh7
	 neWONcgzGKpffloHH3I3NL9PS82/z4u/NxldmO/CI5kntiXxg03N4LwskaoxIgEqdNTKt
	 8ZQU6b4lIYWeHA0sYoj+rDxrCtxyDFDtQ4mcOx5zEgCArm9LQ5eU1eWLZpJ6TXcfGr25h
	 PAD9l6dRvvRhu3IdlQpTuwruMjF8d8XXHpZCCaiFavTXymrFTwYRRrGzRAdtSywr5jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
	b=mN0qV5S+keNdVTqwaurjSkP0KIVMnto1XKTVFH0YOP8n2K16Y/9L1OV2xVCM5w7sCERN
	 fIbjfCBz1wpBtbPEGZ9CU2+3lmneUeK/qpFItVhOJawQ7ySMbGnYt5b7I5Nz7b/OcFUGY
	 6E/fsot/7J1ZJrykzXnLLjOPkRimjfP27Lai9mnTQ18sMonWB8NDvgdGKUuPvsSWMYj22
	 FcaAYKxLXHKfdBRFcRaok3nhOLa7W+sNhE7p7NrfTburGtgAtW/8OzKGSWR5/j3fCKiLa
	 cPlBb/0nJ42weS/twPeffUMYUj1G9FAQvnCBQWfTiiDrs7AJpmytdHIsMo1iyWnH71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="nGwhBA9/";
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F6F606A330
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F6F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nGwhBA9/
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-91e7af9a67fso6444456d6.2
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 06:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999118; x=1797603918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
        b=nGwhBA9/zd00D00UwbWQlmV6sIjiYntlLafNUaYJprvBLmyRvuv+UIJpSltESx5Jwn
         98b9uJ2VPKVpZvD7i8+5sDWOWC+htJeXhNtkUHh6Pe++fMLeYbROqYPI4OuMMSKOzTRz
         S8ps6m0scbASH8etWN2N9uofprb+KqCaS8nDnJDLseglesBpGRsacbPR6JDXTmyZrE/S
         WHl/vgqeEvVjxUBW0QxL4baftViHczgQq6eeJlKwSt+U1bjuLekwXLX+Gruem1+Vg6hu
         A8ybhbSM+oiQ+5ZqaR07q0PeoU3H9DY6Y8W3j2c8YZxkOTVcUmACCpQ8lq3V8fKtsKLm
         KXrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999118; x=1797603918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
        b=RsdmymPZvefVSwnUQB+CHYIQqfZrIEhBMSgfjt2BVlLGjbI1wduuH/kSZpRuYYDQHf
         bRFQHkJ9LmgfIc/F4fNBnK6Mn0vz/KKb/JpymhEB7ojpwpHBPkG0MLRbT6CuPD2od7c7
         MVYn3A3xHe+XRz7mqTZhPTDXEdGnSvRchg+ufs7Hkhxl90apRUu12qfMpWYHywMvLAbO
         Vu6w3wwAVU8sxxgPxVPIv1ZNApkdAADPQqDfeVV0cnj0u8jLn2SwCmRNLEoY1FVuqbI+
         F7ItdeAM1NXdeTeE1pDTW94w7ttyjsHCTY7IH/FTY7EvMRirHiPCGcUz+PfP3GZzFO8Z
         sYcw==
X-Gm-Message-State: APuU4Z9Pn4K3+ynRx7tfqC5zmqTpXZQf4hX7jJ3OAS5GfhuHkeoTqvo9
	yvZlln6BPXBZlUsY7Oo4MdW+ine4U9iRxNprjls9ko5ph+c3VTc9bX7AbGmLWhwolI0=
X-Gm-Gg: AZFdTZcrjrrWK4/QEWsObsuju8xFW4LVvU8z2yG2XU+LwDIkKCYn8e4Xkq08wGMs2bQ
	v8JLIk9F7QiSkmKIqlkjZIhl/3YarSD7Ig+72I2hkXZY0Oox8H+nFDPZ2HAPGrmLViasRrk7FzU
	S+im3KPQ7asJzztLyDM/DG2KBCSDx4gpo+DNrXqGf4cRze5+4tnbCaADAzgYg+UQZjY7xPA7O4V
	xzX9QGkf5Wm8mT/Kg/9+lyOszGhr6CC1DtB+3s/EytYZw/7qd06kpgEpKXNBvn+tTaCKlcCtkyO
	a6ype8P0LMotSNkoRhQMN8X26VA6arzQvlmjfN8y8+f4DjTBfaCG5Et5+CcoaT/0TEZO47F/sao
	samrvmbrCzlK2N6NC2xpSsRZ8h59ftHJ72lKjOEswUlcYxymxU4dn2P0bd5YeL5Qnq2rZa/ogir
	Yk/1RqgspnzUPgN6lWvhYy3yHZX40R+hh/cbUGYu/d9WhPhkzFTrLNbFS8HxizPfQJjBXvQ492s
	La7vWfbgxcTNJmAfUosAwFxUIv1C5rpC1XbNwbkbePnuWmh6aDXRQHxedsxfHAjZFdHdByWnlxq
	RU/qFUPpRyn590EBuSQkA+Qn/hsJkuH6JsuRT00LYW7VtbiEVHahEdq81enI+XcU+67735zx/Gc
	X677ZOcjkKDpE0mapPw==
X-Received: by 2002:a05:620a:390a:b0:949:3066:5563 with SMTP id af79cd13be357-94ae6f6ce7cmr450571485a.74.1796999117904;
        Fri, 11 Dec 2026 06:25:17 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c7bsm246017585a.23.2026.12.11.06.25.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:17 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost: limit indirect descriptors walked per chain
Date: Fri, 11 Dec 2026 09:25:16 -0500
Message-ID: <20261211142516.94046-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

vhost_get_vq_desc_n() follows NEXT on a descriptor that also has
VRING_DESC_F_INDIRECT set, and get_indirect() applies its 65536-entry
limit to each table separately. A guest can chain up to vq->num
indirect tables in one request and make the worker walk all of them.

Count the indirect descriptors walked for the whole chain and fail the
request with -E2BIG above 65536. A chain that walks more than 65536
indirect descriptors in total is now rejected; VIRTIO 1.3 2.7.5.3.1
forbids setting INDIRECT and NEXT together, so a conforming chain has
one table.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4 in arm64 QEMU/HVF with KASAN and
preempt=none: before the patch, a request chaining 256 tables on a
256-entry ring took 0.376 s and one chaining 1024 tables on a
1024-entry ring took 1.484 s; with the patch the request was rejected.

A reproducer is available on request.

 drivers/vhost/vhost.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..c71f20e6c607 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2829,7 +2829,7 @@ static int get_indirect(struct vhost_virtqueue *vq,
 			struct iovec iov[], unsigned int iov_size,
 			unsigned int *out_num, unsigned int *in_num,
 			struct vhost_log *log, unsigned int *log_num,
-			struct vring_desc *indirect)
+			struct vring_desc *indirect, unsigned int *indirect_total)
 {
 	struct vring_desc desc;
 	unsigned int i = 0, count, found = 0;
@@ -2871,6 +2871,10 @@ static int get_indirect(struct vhost_virtqueue *vq,
 			       i, count);
 			return -EINVAL;
 		}
+		if (unlikely(++*indirect_total > USHRT_MAX + 1)) {
+			vq_err(vq, "Too many indirect descriptors in one chain\n");
+			return -E2BIG;
+		}
 		if (unlikely(!copy_from_iter_full(&desc, sizeof(desc), &from))) {
 			vq_err(vq, "Failed indirect descriptor: idx %d, %zx\n",
 			       i, (size_t)vhost64_to_cpu(vq, indirect->addr) + i * sizeof desc);
@@ -2949,7 +2953,7 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 {
 	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
 	struct vring_desc desc;
-	unsigned int i, head, found = 0;
+	unsigned int i, head, found = 0, indirect_total = 0;
 	u16 last_avail_idx = vq->last_avail_idx;
 	__virtio16 ring_head;
 	int ret, access, c = 0;
@@ -3013,7 +3017,7 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
-					   log, log_num, &desc);
+					   log, log_num, &desc, &indirect_total);
 			if (unlikely(ret < 0)) {
 				if (ret != -EAGAIN)
 					vq_err(vq, "Failure detected "
-- 
2.53.0

