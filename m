Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402204;
	b=boIY8JtQ3MQUjhwcNAaXRrIlmqrSsKLDsAWQDPqEdQ5GPgh3PkXGtHRS9NE/+WmpYAWp
	 fFGaRgilVSPI7Lxx0rWFV7WBrjIsjtRGzmmM8bDFYp98ggtSaVaul43rIoV0pl7WwRF7h
	 Y1gMCwiRwEImj9AUWawpi68r4KuCS9LonU6wlfmoCI+WCXof4xH7eVd+CbZ2Q/8+01T8W
	 d+gqTREwns+KguGV42P18f2DXFFJP05x43jnV6gWP+QeZ6SubmKtZ3EZykczERPJMlf7U
	 7COFnQl54ygjkqv2DUVkS/YIhR+YcNGgO656N5HR05kbqG63yXOjgf202pOr8dG2IRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
	b=dIhDakiOdt9p+FXkffkRd0uHL6VGgpipqRuFUmotCKnecKTCwcPFJVFi7TNaIbnBA/rw
	 LzYX69U9UM5Tb4Ufp706fwyA9GuqP90WCD+qaQfIAJ81Kna+98Vsw0/KoIsGONykxWh5T
	 GF+GoNc6g9cje1IvmtyWnI0kYqRcKkizI2clcQwdu0VxXkTwSttKtCEaN7mPP9Hac0v4Q
	 eM8Wep5iOC6LxICM/jvqInDOYjcCMmp1BkzXHkxTRACtVuFIbEqfCPmN2SYYDilFJko9D
	 6y8F+0fVho9Ofllie8d2H7tOIzPugiZIOh9LzpQozuXGX5plyqZZUyJ8tPY6NsDxFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=WFgmU52I;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07E6606A337
	for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 20:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07E6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=WFgmU52I
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9249ee83464so37780066d6.1
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 12:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798402202; x=1799007002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
        b=WFgmU52IjeZm5/0Jr5iyAPm8GzWTm+z1D5GKDh5K+0zc1YSNTaCkmk6afG7ucqSkBR
         5c6yD0/ww++hJSBBqlDlwKMMBG7wu7Mjo/A7yPSy6TfU3TtWjH/NNhGzjkhtXnVuL6QO
         1Aj0EFXU7fqPtBW9kjQvv+m6W/8NhLaWupe+gmxwMtl8mQcX0jKMGIgM1lA5kzGbma7I
         JDBPCxPcQfYyXyap6NMim7pBYTQ3uOg+zsQQXyKoYzkbAUyveK7FJ7KOpq70n6nhSiOu
         4euq+fYkp1yhfPr7yOwBJ7Qr6tlOsyamqhFP2VAPpfv8sYQ+jwAmpzqoWA5oW5KWhEcC
         oGwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402202; x=1799007002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
        b=tG6dITAhhN2nXV5gcibmtNUjYp2BBV3y8GePgQE6PZxzBvkzLXncodEe2H9zdrRsQA
         zWGerVZAd1mOFLMCx9so2rvhN/N9h3k6REK0u3Z0zRR3YHxfDI1dPgubmIffaW/6ZR85
         tsUUrXKBA42L8RnUR5hPoubzPaNYgeWuJkGCJgeyt0lAkCtDZHCXItErV/m1Wr02eiVi
         aXChyC8YUktzKQKE7ej3AZ9m5hx5h0srZGBK0t2AodgqZxrVCRgjSWKZAV3Xo/CvQLE0
         D5y+gaLu8fFNlJEeP4p11WaU23kCozThTyaVVidxznaLYUI8+JcwL/rNVV3yN/EKalMo
         cT+g==
X-Gm-Message-State: AB4q+uFqG0z1mHEX78TGxw+azbSya9iWRIGVWfCDhXNeycfQU5r0AqoM
	zOVyQDf9XgVcYoj1/d9QI83R7fhiYwdMCZ/qB9gQBYWPyZa+D2vOFbzBWnM/GlGi0wM=
X-Gm-Gg: AZFdTZcV/adsb5zMFOo7bi2Bk+KHuYwWoKuJsrXjMXeHslqgoDoOps6wGjzijHprX/6
	akea0c+XxXa5paTQzRgZlENgvaXh+iDJlDgP7adF4ZHxe3X+mkr+oJLVE9sqUbOPNKT9TOYEJu3
	D4aIONSHKnr6f8MFc7sUMKO10TGJO8ccAT5Q3X5zsFpZGxxLCc9B6yYk1uojZp14G4JX9wdCsXG
	D1tZ3rv2glW1AjUDO9gvWv8OV/hl9H3C6k3wRICy5bW7lNFUI6z5lZgpo3ZLOr3iGFwbUwDYDPY
	yig2+0x/uSKzk8DR3hlmNF6MsrS4SLa6jK5EpS94lpT8KvM+58JO5Vcu2DYvCzO6gi71lpfs2z+
	HeB6sjzaXzLfhMlNyiDjkKX5I4XcLRrLqdVVnZCCxzXL8QtU18M0ua7Rms7wApreXsUFMCM/N5g
	NOebCmRDjLwAdbUFcoizplal7xhFN3aF21cTpvPK4sh/XZWx31UBxUFFczTrMmPFEE/WGmDPaeI
	K8wik4+gYw/T/ZceSsmS6et/F5I2wrLCW9nlSvMU6gLtGuVYKzkGwYmK7EAZiLv+0+aaLHp4eTS
	M+sSy4sUHR05wtBNcz3IgQsLmsLJZca2Jbk+Zkxkdxtah96f9nmn/OA9fx8j9zPn42FhOnNFMlq
	4372RuxE55s8arjgBVZ4AHA==
X-Received: by 2002:ad4:5dc2:0:b0:926:52aa:4b1b with SMTP id 6a1803df08f44-92652aa4bdcmr252109216d6.15.1798402202631;
        Sun, 27 Dec 2026 12:10:02 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:604c:cacf:e580:f13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm195304316d6.16.2026.12.27.12.10.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:10:02 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] vringh: bound indirect descriptors walked per request
Date: Sun, 27 Dec 2026 15:10:01 -0500
Message-ID: <20261227201001.8912-1-bugs@stellman-greene.com>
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

__vringh_iov() walks an indirect table and adds each buffer to an iovec
array, which doubles in size whenever it fills up. The walk stops with
-ELOOP after as many descriptors as the table claims to have, and the
guest sets that number.

A guest can queue one request with an indirect table that claims to be
huge, and set NEXT with next = 0 on the table's first descriptor so it
points back to itself. __vringh_iov() then adds that buffer again and
again. Each iovec is 16 bytes, so an array of 262144 is 4MB, which is
KMALLOC_MAX_SIZE with 4K pages. The next doubling asks for 8MB, so the
allocation fails with a warning. With panic_on_warn=1, the host panics.

I used a table that claims 300000 descriptors, but any number over 262144
reaches the doubling that fails. I ran it with vdpa_sim_net. The loop is
in __vringh_iov(), so other users of vringh go through it too. mlx5_vdpa
reads its control virtqueue with the same vringh_getdesc_iotlb() call,
but I haven't tested it.

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/398
  Call trace:
   ___kmalloc_large_node+0x120/0x140 (P)
   __kmalloc_node_track_caller_noprof+0x348/0x458
   krealloc_node_align_noprof+0x19c/0x360
   __vringh_iov+0x854/0xb84
   vringh_getdesc_iotlb+0x394/0x778
   vdpasim_net_work+0x36c/0xd94
   vdpasim_work_fn+0x78/0x170
   kthread_worker_fn+0x21c/0x438
   kthread+0x36c/0x41c
   ret_from_fork+0x10/0x20

Return -E2BIG for a table that claims more than 65536 descriptors, and
for a request that walks more than 65536 indirect descriptors in total.
The next field is 16 bits, so a chain can't reach more than 65536
different descriptors in one table, and vhost's get_indirect() already
rejects longer tables for that reason. The total is needed because a
descriptor with both INDIRECT and NEXT set lets one request use several
tables, which together could still grow the array past 4MB.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
Claude Opus 5.6; I reviewed both of them.

Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect cases")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: rewrite the changelog to answer Michael's questions. No code change.
v2: add the size check in move_to_indirect(), check for a loop before the
total, and correct Fixes, as Sashiko's review raised.

Tested on mainline a3e4404bbb72 in arm64 QEMU with vdpa_sim_net: with
panic_on_warn=1, the 300000-entry loop panicked before and didn't after.

A reproducer is available on request.

v2: https://lore.kernel.org/r/20261225170137.6331-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261211142521.94281-1-bugs@stellman-greene.com

 drivers/vhost/vringh.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
index 5094715dd8bc..aaf9d48a9582 100644
--- a/drivers/vhost/vringh.c
+++ b/drivers/vhost/vringh.c
@@ -202,6 +202,10 @@ static int move_to_indirect(const struct vringh *vrh,
 		vringh_bad("Invalid indirect len %u", desc->len);
 		return -EINVAL;
 	}
+	if (unlikely(len > (USHRT_MAX + 1) * sizeof(*desc))) {
+		vringh_bad("Indirect buffer length too big: %u", len);
+		return -E2BIG;
+	}
 
 	/* We will check this when we follow it! */
 	if (desc->flags & cpu_to_vringh16(vrh, VRING_DESC_F_NEXT))
@@ -303,6 +307,7 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			 void *dst, const void *src, size_t len))
 {
 	int err, count = 0, indirect_count = 0, up_next, desc_max;
+	unsigned int indirect_total = 0;
 	struct vring_desc desc, *descs;
 	struct vringh_range range = { -1ULL, 0 }, slowrange;
 	bool slow = false;
@@ -344,6 +349,11 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			err = -ELOOP;
 			goto fail;
 		}
+		if (up_next != -1 && unlikely(++indirect_total > USHRT_MAX + 1)) {
+			vringh_bad("Too many indirect descriptors in %p", descs);
+			err = -E2BIG;
+			goto fail;
+		}
 
 		if (unlikely(desc.flags &
 			     cpu_to_vringh16(vrh, VRING_DESC_F_INDIRECT))) {
-- 
2.53.0

