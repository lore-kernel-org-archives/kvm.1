Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402200;
	b=19rJG6hiqAQj6UaGg0YJxWI0jf05nzqp3WTOHM+3lhjICfjmGkroTSK7GP7Wm0yByBy/
	 KmOfLlIYfHBtiva0qYfNDrfXY3poA6UCltQQn0rd3hKXka1LZBKm6a1QNDazkYVOsX4Dz
	 oWdfj6gTZrl8YSRvCI30GoCOQU55AXCLma8gYlu5DwAM30ZzrLQE0NlATLk1ZA0PXmkVy
	 PScVInZ1tGIG3O8hqQDNhCkugdri8MduZPeFks/mk00wy7vMHb0e6jfcEGeTkyvEHgVpR
	 k8tI4gHl4SjjkJXtjoLR6temU7Ztf/4kmbPpxnoDyLxSNJfLk2z1BZXeSV7U1o0ZomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
	b=KGou6282an8+AjwJ6q9sr9BM8nvx+3K0ylu5chJCH06+Z9ZJSWrFNGIBaLbvXVv51HDQ
	 41FpluU/OanSZ37HPiUCJi4k5V888MIRWPch0iw/jvtbV4TxHOwBc5sLFMWqWlLX9lb6R
	 FVZazefPkelTJB+dsPBJQd2qyYzPMCHEH/gdq0dgxkqWExqrYHjiFBI2UkO0WbhG92oJb
	 IMZQQFyHh1skyJaWjl+9uZo+SmF6jh1bPvnAB0WmcV9zUZmxWTiFWVZV129ueoY+qBeX+
	 1kN9AvsjjzFKQ1YQRA6fsyyLkTYXP4+T+n4Y91IZIYZNVnFPccEX5JtT29ipu4pR2wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=MvHny78S;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB53A606A31F
	for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 20:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB53A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=MvHny78S
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92110499585so52739306d6.0
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 12:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798402198; x=1799006998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
        b=MvHny78StHkyyksQoQ2uZ15wahQB+icCch7/lLJqoYXjbMDHrZfaAy1wXrnxM8UA/e
         h7SFBcuziDGcIxdlmj9NEGiOmGB1oTfBDreZIf+DSd6BNKMIOmayFOUVS3AbbnITDBgr
         SjNx1CFy8ROvSkcImkUP1Mf+wpfNgUhoR+Mv/NlyPtQhxj2ojN30OOMF0vilM4HQzrdy
         oRcKwMvAyisG3JVe+6KPQWc5MF8M7hx659V5V+P8YTW31aEvjCOxoVleyTSGmbqmqCev
         m7cQogZW4DhOqm9oQESt6yhJsqjk1CzEVqXovoRPBlT1rZka0qZ7g2uRVt+bU55ZYwq3
         Ut6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402198; x=1799006998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
        b=f64LU3dLvhkuCi+wD154ZxmRfXG+O6jsh6k/BSq9mc3NHGBtRVrDvu2M/X4tvy90F4
         zkUJ4zK3RbKUqSMlW7KDFfmjk4UnD1ffTqU0nGcZwMTsqxBEOBKHLnhJsv90GLeGSiUR
         IO6ivOT6gog0PcIDM0nr8I8X/vdXQW5BY4mftg+8xE2ixX6nco84PDxwpLZRlLzJMTQo
         GMjQHBOg9Q2WId//5uxpmAXNkgRmM7/3ij0xFLmasYUST34QS0Ru8DNt2GXY7DYhVkaO
         63tpH15yRoQmm2CYfASQJH2uaJU5Ra3ZjVxNbghgfm8UyotxkMyNkKMqQJp2zlBj9tXS
         igrw==
X-Forwarded-Encrypted: i=1; AL+hErGdvuBsFspdEWG1CCxB59Q+YL07L4bsAfw4xJ8k6NxBOxD4zFd+kFpYRtNjzWNmWv5wIWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE65yeF2MIrCClf76V2C3XkILJM+BDunUW7KTtqAyo8GLCDM3SE
	X6U9lwLrPvIsV8sYri0Gza6KsxyspFhS8cTRrX8Uv9Jl3E+UoWnq5dLlOEViEv/1I9c=
X-Gm-Gg: AZFdTZdCYfvlK8cRUsFIEFjB7beOvOQ4G/Dt/cGjozvDHoRbRSCOB83ILnuiv1egcwE
	yAtTUR/ClbXU6tVGNiJtxP3AUBnFpn2Lj21a/jQEIgwILKEpvEKC64enLmo+N7zXutzaLxT2nON
	CocCSardYyc7inHS9RfMFTX0SFmDJu9KYjIBaiGC3PZWDnzr6ocrvAQain8svWfEkSr7pPZBMHQ
	TkzyXaHgYMkczGZEwgkWI+nyuDmSbBZ0Ns4JcJacioVfYJ00LLuASSGcKITChIRntbo+W+J45PG
	uPsHbf2KVnRhUX8p1Xf5Vts0VKEtAawxFrLBchsyVu4drgZo5u5ceG0vNm9Go5JFXg6Q7dfQIit
	U+9lwgRd8pWUS/GaW+5NzQhQcf4kA8RVfASkYEGjQ7XhEgX9PIz0f9Pq2jAeLilvCjiCWfU8AhZ
	HceEnzWSNoyFtozZELbK9OQYzsTtoFANMFdvcICAMj4fPj5tPPyKHRwNww0GPJkBtOJn695St4Q
	LJ4rC1MIrVEYOLfcTnmjmi4IRow13aHCG3afkhTj6qKRu3OC19AevBiV/Chkz6oP1ypwmukwPq8
	y3qtHgaTrRtbpJzUS1P9OhjbZ3nBJhIeu2jLU4zlN1hA9dfs0B0pxdM32hcHwHndVA3amBFkG0A
	MtWSoGUOdYNio7soLZDejLA==
X-Received: by 2002:a05:6214:4689:b0:924:95a3:834a with SMTP id 6a1803df08f44-9249fda5df4mr350862966d6.32.1798402198564;
        Sun, 27 Dec 2026 12:09:58 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:604c:cacf:e580:f13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm218011386d6.8.2026.12.27.12.09.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:09:58 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] vhost: reject NEXT on indirect descriptors
Date: Sun, 27 Dec 2026 15:09:56 -0500
Message-ID: <20261227200956.8732-1-bugs@stellman-greene.com>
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

vhost_get_vq_desc_n() follows NEXT on a descriptor that also has INDIRECT
set, so one request can use as many indirect tables as the ring has
entries. get_indirect() walks up to 65536 descriptors in each table and
starts counting again for the next one, so one request can walk up to the
ring size times 65536 descriptors.

A guest can use that to make one request take a long time. I measured it
with a user process driving /dev/vhost-net in place of a guest. With a TX
ring of 32768 entries, the most vhost accepts, one request took 16 to 23
seconds. With 256 entries, QEMU's TX limit for a tap backend, it took 0.19
seconds. The vhost worker can be preempted and I didn't see a soft lockup,
but the worker does nothing else until the walk ends.

Fail the request if a descriptor has both flags set. The virtio spec says
a driver must not set both, and Linux's virtio_ring doesn't. A driver that
does set both works with vhost today. With this patch vhost reports an
error and the request never completes.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
Claude Opus 5.6; I reviewed both of them.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: rewrite the changelog to answer Michael's questions. No code change.
v2 said it was tested with preempt=none. That was wrong: this arm64
kernel doesn't support preempt=none and used full preemption.
v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
suggested, since v1's entry count could be bypassed.

Tested on mainline a3e4404bbb72 in arm64 QEMU, without KASAN and with
full preemption. With this patch the same requests fail in under 0.1 ms.

A reproducer for the long walk is available on request.

v2: https://lore.kernel.org/r/20261225170133.6282-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com

 drivers/vhost/vhost.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index a00151932e4e..bf2f0e8e155f 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 			return -EFAULT;
 		}
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
+			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
+				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
+				return -EINVAL;
+			}
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
 					   log, log_num, &desc);
-- 
2.53.0

