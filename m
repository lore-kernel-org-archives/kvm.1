Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999124;
	b=ves+dMIZ79NWyvwffvhRXjFKJL8+o5K9HW+lLb6FHRySQ94oHk804Rzr66MFJsyzobOG
	 xNoPCZRwDc3sdxhBziUGDdS1bbqI7Awr2D1XgoLn4SxhGnR9s1jR0aCMvFERurb8auicC
	 N/ANwwAtucQgCv96d3IQ9vDgEL0OFuGXUcYYMeQ4BSWmoQUhf29z5kVQWGGmN0sC4lokg
	 27cGDQyMBkceGnZSTsxhxYreIhjYi25Y5dlwYu55G9HE2hJhnO3ta/8xWU9+xWYujKhkK
	 B8XJzlhGWmIBRrdp620sSVaMssLv4ks+NMrt74chD+KD/qd2JMRXDr0IhM19nD6VBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Za+vXBr0Woxjokg98r+++bxFEacAwUUxwAHmqTdSbgg=;
	b=DsyEbQJUJyEIh0awzxNyoy5+ZJuxdUGdaL3T8tWz87CyfhqvK8oWyT4KaL1rwgWyt9fk
	 nz5wgsR/qScRnLlXJ7o5wQZIh/9jzBC4NpGNCKzTZG9UoObyPIvVHksqcZhjJ0zICILVn
	 N4Kyn/TD4lTbQyipnhYmcxiYG+cyyZCN5VAwTjo/pd3v5r23Z0LctGnMQCwM3Rj1cTXL9
	 2qoMWdq+IfHLavteCczghPx9zLUiYhr7qmr1I3jVOvlJ5VH6IDyxcu+gRg0rqqbGMeCcF
	 OUH8/fVpgAuiKVJoakuXSKLtlYeHr5MjeMae5nrflFDRxDv3UiMGyaclwPvQOUJ2bTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TmDtiJ9q;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC43606A697
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC43606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TmDtiJ9q
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f20b304c0so68805085a.3
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 06:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999123; x=1797603923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Za+vXBr0Woxjokg98r+++bxFEacAwUUxwAHmqTdSbgg=;
        b=TmDtiJ9qqg+ZFuNKNkNqi2BkVNTzeVJYc7FpjSVwWe3xYP59TNuhtb0QXi6P+YPNs8
         3hSrrkIRkYIgWr1dh4SE/CEGMXzaq0edn/FN/ZoTnbtMMb0N248vEIlO7+EPzCUQgwg+
         Pdibn2WNDIpAyf+tgwzNLmEXYJOPFyMDtxfOxgeJmi0vUlzf9D77LHgdYmcX3OJx6W/2
         HJkkKTwLiNw6vePi6Dk+9eXbwLb7CJVnit6j5rNLTpZB9qLqCM/XsYe05FXPd6JpIwxU
         QRXeH0oJY+zMh9xkUgE4ZYFvNbGgBoRyqV9KZY7vzRvvacvwK5voI67L9O6CB7kSNMFs
         TGzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999123; x=1797603923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Za+vXBr0Woxjokg98r+++bxFEacAwUUxwAHmqTdSbgg=;
        b=k/gOHyRiTnAEMusYmvR3yHiPvMvFj4CIVd1lMwjvYVRPOoozGnB6RuqiQ1NU0xWRVT
         rwREVlOYGeF0XaLsIRGWj7slXjtQT52e7Rs+4B01EBvpQkjkxLf1dvgP6WC1+vTassM8
         W751UlWEB1RLnWTg3IxViA1515SnLlhZ8x1bC88wsYDWj8NVrRiymrFDQmvpjYN8mwWW
         QPp5m8nXvroCTSKBoUzJ/nzmVyuNrqCrrqtRoM9uWe++lY/n7gkOaAoCQO7KG5l2HLCE
         yNJR6WAlQj5lPHILzXbgkk+vzeW8NIIxbUYIJv10AujKJ7giyJDYOdkK/eFxcOzdwBEo
         MhcQ==
X-Gm-Message-State: APuU4Z+QUK2SBlwHLrd67EHyTO/5N/gqhvTbErbF3IU/MRdM26eVaizh
	lUAKCtj8fkrC3bqMv/on4d0cI+S4HuipGycVMUIL9R0TyO0zO+mIhN/Sbs138Cfp83g=
X-Gm-Gg: AZFdTZeBrQcyVpXsjkKGIpeCfouYrtEyJ2itUvwY1tRjqqapaU500NMS50POq8wQH1v
	0tEO+Ncea6VZO+fpg97hQDwtE93z9srGv7O2peHAAR/LrniuYe5jEQu9O3e9AC1yqExA3RP34to
	UM1oJ/ueWP5kwophG8lcrT1EvgysXbfO2TM3XL2BLDzWZZEHzg2Dj8wAS80zGWqRRM6sQBo2H7W
	OHwK0I3Cuq7MYa2GYRfoGFJSp1b57bm6+UaiWPWvprjq0jc9rxWrUBDNp3Oen1IggGzVqLYHcPS
	JXXNCjPcQ55boeC6YKPo05BKyFXO4v5zzw6hABr24nHxHKSx0gH/ox0UTRGJbvTTefupehXaXvZ
	pE47yJyTd27g+OO8wnF2N1u2FAHLL2/lQUxjWxi6OV53lhL6KvoK/8I1Uggf2S2ORXfIhlP/lOR
	gjvblMs4owEseh5mtNg81El1qcXWeCcLjk8UtyOZrwkOa50dSP1LNYO0y++h3EUbmav852QYHZG
	C7QC6sH/aFfXm9VbM1pge2oPevc1X3+pCK64Xo9rruoabWYF9fx+KLBRhJPD0aUBO6cc8UOzF++
	iuWRWCOs8w63FoyxFOm376R2L0bEa7GI+TLgp8UD2beKsZT3jad6Q/FMcDY44OzwO8r9yv1Z
X-Received: by 2002:a05:620a:4445:b0:93c:b10:7243 with SMTP id af79cd13be357-94ae6a80271mr442907785a.5.1796999122580;
        Fri, 11 Dec 2026 06:25:22 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae5113766sm245311485a.43.2026.12.11.06.25.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:22 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vringh: bound indirect descriptors walked per request
Date: Fri, 11 Dec 2026 09:25:21 -0500
Message-ID: <20261211142521.94281-1-bugs@stellman-greene.com>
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

__vringh_iov() bounds a walk through an indirect table only by the
length its descriptor claims. A guest can set NEXT in entry 0 to point
back at itself, so each step adds the same entry to the iovec until the
claimed count is reached. With vdpa_sim_net, a control queue request
claiming 300000 entries grew the iovec array past KMALLOC_MAX_SIZE and
___kmalloc_large_node() warned, on mainline 7.4.0-rc6 with no test
changes:

[  170.203838] ------------[ cut here ]------------
[  170.203843] WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/338
[  170.203857] Modules linked in:
[  170.203863] CPU: 7 UID: 0 PID: 338 Comm: vDPA sim worker Not tainted 7.4.0-rc6 #1 PREEMPT(full) 
[  170.203866] Hardware name: linux,dummy-virt (DT)
[  170.203868] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[  170.203871] pc : ___kmalloc_large_node+0x120/0x140
[  170.203874] lr : __kmalloc_node_track_caller_noprof+0x348/0x458
[  170.203877] sp : ffff8000826177a0
[  170.203878] x29: ffff8000826177a0 x28: ffffc3519ec98bd0 x27: 0000000000000000
[  170.203882] x26: 0000000000800000 x25: 0000000000000000 x24: 00000000ffffffff
[  170.203885] x23: 0000000000400000 x22: 0000000000800000 x21: 0000000000000001
[  170.203888] x20: 0000000000000820 x19: ffff0000eec00000 x18: ffff0000e0a92190
[  170.203891] x17: ffffc3519ec9d97c x16: ffffc3519ec998b4 x15: 0000ff85cdd5a400
[  170.203894] x14: 0000000000000000 x13: 0000000000000000 x12: ffff8000826176e8
[  170.203897] x11: 1ffff000104c2f3d x10: 0000000000080000 x9 : ffff0000e0a921e0
[  170.203900] x8 : 1fffe0001c152439 x7 : 0000000010000800 x6 : 0000000000000000
[  170.203903] x5 : 0000000000000000 x4 : ffff0000e2978000 x3 : ffffc3519ec998b4
[  170.203906] x2 : 00000000ffffffff x1 : 0000000000000001 x0 : ffffc351a31f2000
[  170.203909] Call trace:
[  170.203912]  ___kmalloc_large_node+0x120/0x140 (P)
[  170.203920]  __kmalloc_node_track_caller_noprof+0x348/0x458
[  170.203923]  krealloc_node_align_noprof+0x19c/0x360
[  170.203927]  __vringh_iov+0x854/0xb84
[  170.203930]  vringh_getdesc_iotlb+0x394/0x778
[  170.203932]  vdpasim_net_work+0x36c/0xd94
[  170.203935]  vdpasim_work_fn+0x78/0x170
[  170.203939]  kthread_worker_fn+0x21c/0x438
[  170.203944]  kthread+0x36c/0x41c
[  170.203947]  ret_from_fork+0x10/0x20
[  170.203951] ---[ end trace 0000000000000000 ]---

Return -E2BIG once a request has walked more than 65536 indirect
entries.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: f87d0fbb5798 ("vringh: host-side implementation of virtio rings.")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4fe2f2be3cb718095483d46330808 in arm64
QEMU/HVF with KASAN and vdpa_sim_net: the 300000-entry request produced
the warning above before the fix and "Too many indirect descriptors"
with no warning after, and a normal two-descriptor request completed in
both.

A reproducer is available on request.

 drivers/vhost/vringh.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
index 5094715dd8bc..3b600f1b9915 100644
--- a/drivers/vhost/vringh.c
+++ b/drivers/vhost/vringh.c
@@ -303,6 +303,7 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			 void *dst, const void *src, size_t len))
 {
 	int err, count = 0, indirect_count = 0, up_next, desc_max;
+	unsigned int indirect_total = 0;
 	struct vring_desc desc, *descs;
 	struct vringh_range range = { -1ULL, 0 }, slowrange;
 	bool slow = false;
@@ -334,10 +335,16 @@ __vringh_iov(struct vringh *vrh, u16 i,
 		if (unlikely(err))
 			goto fail;
 
-		if (up_next == -1)
+		if (up_next == -1) {
 			count++;
-		else
+		} else {
 			indirect_count++;
+			if (unlikely(++indirect_total > USHRT_MAX + 1)) {
+				vringh_bad("Too many indirect descriptors in %p", descs);
+				err = -E2BIG;
+				goto fail;
+			}
+		}
 
 		if (count > vrh->vring.num || indirect_count > desc_max) {
 			vringh_bad("Descriptor loop in %p", descs);
-- 
2.53.0

