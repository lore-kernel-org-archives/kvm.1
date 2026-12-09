Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827977;
	b=NeZHhC3VJ4F7RxRsNzFh/hEQM+FD2Xj+hc9mxIYDCNtFXhn2oYKiNItnG6axgTkOdn8+
	 HtV/n4KyAGtcWj93IIDPB0G0KJ9xz+bLNCwl0KX3IjmP0qO63FeRLn4Puj9ZIFI5AvGEU
	 lBin6aaJUdoHuSl1nt/0ERQ/DX0hWASPTl5TiWUUTOlmxZ889r7DPQwIn9KOTQpgCuoiJ
	 jmBYCyIYp0gL1qVWYVl8b62G0wpQu9eOMtUcM5o7tr41U+LTn0L4tAiWvS42A7hTHJC5J
	 P88wO0iQRWO4RiXp+33SPMUnhL+ALDhOFBqQ3BhXaAekzat+W96CmV0qJUV5SfHDzUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1/8IcCK+HHGHvUgjlsiDBDPfh7EzeIpQE32wpP7c884=;
	b=KTCIomS6OkuGEmiuWDTQvZ4iDWE6j7E7a31y2lrayzt5Jeq9PBX+cHt3tmNfU+PNYAkm
	 XzJavxkilAIm5xMHYK12/GMEFm/NCdA1f57U8RXF2kBWexCDgPq3WfrXqRxN9gkuAdlUP
	 dXloRqUX+tqYhjDWt7q0HlqSAzzkaVtVF8i3DqcuL48wUUo3BQw/nMxG+q6d9dtOvy0yu
	 IPY0+xLJN7Q/UTi6k0iXWTRLn5WvOIPsWW8E7tw2gkiTJSZNG32JQVSER0Ux+p8AzvE1b
	 yUuTTPzlmKzMIfyqiDOHS/aPUFzHGARm1tR4EBHkWcwZ90IqbhKRd/yhTtzIgiWKEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T0M6/rjB";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB31606A687
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB31606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T0M6/rjB
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04e3bf46dso9041195ad.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827976; x=1797432776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/8IcCK+HHGHvUgjlsiDBDPfh7EzeIpQE32wpP7c884=;
        b=T0M6/rjBkNe2+eYq/x7HE4uoYp1phRk6JoyrOUzoRytNiwmYeGDA3M30YvYwt4V4kb
         CKXxiHcAZsrO/+Xd7XrQl/yUbtO50Zkjh58BkcLnCfh2MWVSr5n2e7P3mdG8JT28Oq/o
         5AWJLSeE86K1P71XgurIOrzRQnbSsu9FrtLyJ1jQDlilAfqZKOLjWmEqlfdtBtf4gDHt
         8daUjmw1Zryw9+56d0t9xu6eIA2lD5shrj+coFLacP/ki2YkL46qCrhV+IjeftII/AKZ
         M0E8EFzZ9BxRbodHOyss5jMpqG/0NuF1tJwxsq65TMK+oR2ZpSx5tg+jmcEmVDFp3Tni
         QadQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827976; x=1797432776;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/8IcCK+HHGHvUgjlsiDBDPfh7EzeIpQE32wpP7c884=;
        b=WFpDZZnMY2+03811McY60AJsXWa8XG+v5oEgmXV1VS8MtM8a589zg25QZhEl3I1rcz
         RdodAnJoypF9IISgRU9boyYGbeTYUw42vK4ZYIVAGN/DULdxxL8Uoy60wVdvodYKL72f
         1zzDnS4JwlxH2IyeZpTzoWkH6KCNW5XIFH9dl0ihLzGiBHlDJ2g8+USm8AcI4U5O8njs
         tXm45cgEcVfiKbYk9YLQ8Uw9rxP1T4+BVvfe+r2YopBJ4ny1FviLeQZKYeaYN5103yj+
         5RR4x6tM5YyGcS29iO0RNeHb8KgHb0EJA6nrMTMM6+6Ital2woa5Lsyo8HcuAlfi7sO6
         x+qQ==
X-Forwarded-Encrypted: i=1; AL+hErGf5wJnNUCaPPKp0zkPnkUKhg3AEZ1IGOY2pJtWtLpPteguzn2fqAr3IAHvaMX0xc8+ves=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPuBs35UniUav9SQPm5JH3dVh8MF7NJrTIssti8N/J5bUExWqO
	h0gj2bQIasZuwpETt8FZDviP7dLvW1QrDNzC7G6NDliF4sP8bvbLgbWk
X-Gm-Gg: AZFdTZdEoekWFJwPq7Xjx60ayzuF5MZIwAo8mpxqp99H0l3fecfGaubekfmjt0fnYEf
	+aF82TiB9wcb1lBlaQY+YMtcXjyEI/HLXyHohKFFhRQfIhI6CWUmuXOvn9DYHcS4FPUyOUKfIpP
	/5xXzMDvNzTOBWH6X/KExuezi5BqGSSsn22orudtNX4tbqJ/PUm5AAUyIQLTkMWtzmZMHhSP3lJ
	/nQfOi0LFBXr3rK7XYb77xBHGrcav6rjZPysBYFcYQP+jWlUM098dcYUNP+BsMMg094QgndLNl0
	Y6upSJGy7LbuVcbLtYRoTx1SIOksGlb7783s6lbNh5I58fl1DwAVxxojarSGqylnUv9JLIZCwVj
	2gFXDlOoFwZFx4HoeYlEtjQIteP6XTBdUOCxUREERKFzRYOPc2wa5xpkgJ/vilS1qmV76s0qnO3
	nW5dmREZcAZDw8xVrVa9IeL5LwAizLRxSydoc9YVYKk0PCSY/3bddfk1efSU1KsDf1DuzX4bF2W
	5xfoO+KSet9Jg2LaA50i8XVaHvyVuozTD4ApRHYsM71KC29zn5a3Bv/d17kae/Vr5n/CJKJ3kF8
	TWK9coeyCkLjj/a3/m/dgs5gmKzt
X-Received: by 2002:a17:902:d511:b0:2f0:2361:6da6 with SMTP id d9443c01a7336-2f42c41b49amr33366615ad.26.1796827975559;
        Wed, 09 Dec 2026 06:52:55 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm18220715ad.64.2026.12.09.06.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:52:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bobby Eshleman <bobbyeshleman@gmail.com>,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v8 0/3] vsock/virtio: reduce RX per-packet socket overhead
Date: Wed,  9 Dec 2026 14:52:46 +0000
Message-ID: <20261209145249.143330-1-physicalmtea@gmail.com>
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

This series reduces per-packet socket overhead in the virtio-vsock RX
worker.

Patch 1 separates socket lookup from processing under the socket lock.

Patch 2 factors out connected socket matching for reuse by the batching
path.

Patch 3 retains one socket lookup reference and socket lock across a
bounded run of established STREAM/RW packets for the same socket.

Performance:

The measurements below cover both patches in v7. Throughput uses vsock_perf
as the host sender and a custom single-threaded blocking receiver in the
Guest, with the receiver on CPU0 and the virtio-vsock IRQ/RX worker on
CPU1. Each row has 16 accepted, balanced AB/BA pairs and a fresh Guest per
state. The fixed-syscall campaign was collected separately; each table
compares paired baseline and series runs from its own campaign. The host
uses vhost-vsock.

Accepted runs also passed byte-integrity, CPU-affinity/migration,
IRQ-activity, host/Guest steal, I/O-wait and swap, sentinel,
kernel-diagnostic, and applicable perf-validity checks.

End-to-end RX throughput
(64K Guest recv() size, SO_RCVLOWAT=1; Gbit/s):

  payload  baseline RX  series RX  throughput change (95% CI)
           (Gbit/s)     (Gbit/s)
  64B          0.1212      0.2555  +110.81% [+106.99%, +114.70%]
  256B         0.5551      1.0212  +83.95% [+79.94%, +88.06%]
  512B         1.0568      1.8761  +77.53% [+73.02%, +82.15%]
  1K           1.9260      3.1453  +63.31% [+58.58%, +68.17%]
  4K           3.9497      7.5715  +91.70% [+86.36%, +97.19%]
  8K           4.8355      8.0738  +66.97% [+62.71%, +71.33%]
  16K          5.4708      8.0804  +47.70% [+44.61%, +50.86%]
  64K          5.8880      8.2147  +39.52% [+35.87%, +43.26%]

Fixed-syscall stress test
(receiver recv() size = sender write size; Gbit/s):

  payload  baseline RX  series RX  throughput change (95% CI)
           (Gbit/s)     (Gbit/s)
  64B          0.1435      0.2750  +91.60% [+82.19%, +101.50%]
       recv() calls (baseline/series): 1048577/1048577
  256B         0.4218      0.9659  +129.00% [+110.65%, +148.95%]
       recv() calls (baseline/series): 1048577/1048577
  512B         0.8062      1.6979  +110.60% [+94.49%, +128.04%]
       recv() calls (baseline/series): 1048577/1048577
  1K           1.5116      2.9585  +95.72% [+85.22%, +106.82%]
       recv() calls (baseline/series): 1048577/1048577
  4K           3.0190      6.3147  +109.16% [+99.17%, +119.66%]
       recv() calls (baseline/series): 537756/525298
  8K           4.0434      7.3899  +82.76% [+75.28%, +90.56%]
       recv() calls (baseline/series): 276505/263947
  16K          4.9556      8.2543  +66.56% [+61.89%, +71.38%]
       recv() calls (baseline/series): 147233/132504
  64K          5.8581      8.2548  +40.91% [+36.91%, +45.03%]
       recv() calls (baseline/series): 50990/33103

Request-response latency
(ping-pong RTT, 10,000 requests per state):

  payload  baseline mean RTT  series mean RTT  change (95% CI)
           (us)               (us)
  64B               121.067           120.977  -0.07% [-2.45%, +2.36%]
  256B              120.733           120.809  +0.06% [-1.69%, +1.85%]
  4K                123.161           121.525  -1.33% [-2.87%, +0.24%]

---
Compared with v5, the performance suite was rerun with stricter validity
gates, including host/Guest scheduling, steal, I/O-wait and swap
monitoring, plus QEMU affinity and migration checks. Runs affected by these
sources of noise were rejected, so the current results better isolate the
RX batching improvement.

v8:
  - keep patch 1 unchanged, including Stefano's Reviewed-by
  - extract vsock_connected_match() in a separate preparation patch, as
    suggested by Bobby
  - use plain socket and packet-count variables and inline the batch
    helpers, following Bobby's draft; move STREAM/RW selection and the
    64-packet limit into the guest RX worker
  - retain the post-processing state check and validation result handling;
    keep packet counting in the guest RX worker
  - rerun I/O throughput and vsock_test on v8; no functional or throughput
    regression observed
v7:
  - remove the redundant buf_used + len batch eligibility check and the
    now-unused len arguments
  - drop the 64K byte cap and virtio_transport_rx_batch_can_add();
    the packet count advances by one per packet, so the post-processing
    check ends the batch at 64
  - remove the sk_prot and psock eligibility checks left over from the
    notification-deferral patches, along with the associated single-packet
    fallback branch
  - restore the original trace_virtio_transport_recv_pkt() signature now
    that the batching path adds only one call site
  - rerun 4K, 8K, 16K and 64K throughput tests after dropping the byte cap;
    end-to-end RX exceeded the v6 byte-capped results at every size, while
    fixed-syscall RX exceeded them at 8K-64K and was 0.34% lower at 4K
v6: https://lore.kernel.org/netdev/20261127062700.29387-1-physicalmtea@gmail.com/
  - keep patch 1 unchanged apart from Stefano's blank-line nit, and add his
    Reviewed-by tag
  - drop the metadata-budget helper and the rx_buf_full() batch boundary
  - apply Bobby's receive tracepoint refactor in the batching patch
  - remove the locked helper's batch-specific parameters; return packet
    validation status and keep the continuation check in the batch caller
  - keep sockmap eligibility checks at packet boundaries without taking
    sk_callback_lock
  - move notification coalescing and deferral to a separate follow-up
    series
  - update the performance measurements and add fixed-syscall stress results
v5: https://lore.kernel.org/netdev/20261103041134.33310-1-physicalmtea@gmail.com/

Jia Jia (3):
  vsock/virtio: split socket lookup from locked RX processing
  vsock: factor out connected socket matching
  vsock/virtio: amortize RX socket locking for stream packets

 include/linux/virtio_vsock.h            |   8 +
 include/net/af_vsock.h                  |  10 ++
 net/vmw_vsock/af_vsock.c                |   9 +-
 net/vmw_vsock/virtio_transport.c        |  40 +++++-
 net/vmw_vsock/virtio_transport_common.c | 207 ++++++++++++++++++------
 5 files changed, 213 insertions(+), 61 deletions(-)


base-commit: 8df0638138d3e0344fd1fb36cf2d1ca1cf5028f0
-- 
2.53.0
