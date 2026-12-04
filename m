Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397117;
	b=qi37UIszBsgVYw2D1Eu7E0336xgoxTABaIJGMY3J3BHgUQta2+wDzSt0w4QgH5etPSsF
	 Pu9jrM9dqDJQLUoJAIWIdqm7UZ+ZYdAKSnDwjU7y8qOZOxxAqIo8ULGGTtLWQsU9svw6f
	 qy/iE1HGyREpZqM/6OqBWU7XsDuQBBUnFocuVI6leuITiQiBSe22W5S/fzT4+ODb8OalU
	 F/boUiRXM54m7CtlF2gxKGQP96mFvVO2aPPGYdVEFF0zYlRvHddaMznoisbV18I1hBlHd
	 WeZFQJEDWhzfeJiq0Jpi29zMXV6RQEumP3mh0Isd8sKIkzMOSFXb7TIvl4ds8Ayya/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jDlb0mnhaflLk77aULzhoOnE7HtjK3JF1HgTy7ULxyY=;
	b=R2gym1gUepmXAtYrFDJo4gBTX6/e2a6GBWVvSQq7kMjhUmd0LQHaYT332rsqNhcGvzle
	 sKTfpyF84I5+Sd1NihOtMIcTLLSYv05jqH5AcAseyrGjMKGIhkW2Lg/GgbrflO9yK6FCq
	 +baBHLqyf3rB2IbuBLNrIJ0yTG9itVle0GVBywyWhD8gjs+Dh9g5JJt2Hs5XG0Y6J3vBt
	 p/ikcTGrsF1wNqgMeePMGij8qAyrRpVHx5eU9OrZYwybi07Ey5OlbfhQY391WcO5DRpsR
	 IDgPUMDdcXF6RUHxIUfTO2p4pbZQOqP7DJoJm5CiIITmnlRFJnL4BSi7Zk/OSeBdubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmWmdoEd;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C18F606A338
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 15:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C18F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmWmdoEd
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03eeda984so6441025ad.2
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 07:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397116; x=1797001916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jDlb0mnhaflLk77aULzhoOnE7HtjK3JF1HgTy7ULxyY=;
        b=OmWmdoEd87o8BzoE2KNyh40CfzVOS+jj1K1cOqk4ZScytUs9FhUIKbRxeBwLFXY54l
         awIuBYX3B58NCkomQaUagH7ycZc3alDKeqAjhcpF1MOQjfLI2d6I8J1MidsWcCZh/qQx
         4JNU78R/u4T6O4E0D3q6VpSeFCZVw62htRnwdJMT5HNxqk9ts7/ZdfEBeAvS37RuheZq
         hZhNG4TFLE7o3WweyOMHA8G1mDxSqznVyzlVU1Ri3N7kU3bS0p05S/6BMnjeiKO88ycJ
         zN4+y7MygXC2XkNmckiWTEfpifOcqEzZoqtvWRimpZeD5czT4d6Olxa/Frsa7zTzXfMM
         dHTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397116; x=1797001916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jDlb0mnhaflLk77aULzhoOnE7HtjK3JF1HgTy7ULxyY=;
        b=iWZD+rmzMDBntbwJNNBGhTDlhdUSUgeZTb0mfbaz7FhxKyv/sp1FOBqIUfEHF6a1Cb
         P6N3T1boz8gerHbcOJROFlq7BvbHIC6ldyqu+1n78VElNEyYyfODCEGQPF/360PBn3EP
         +ATZanGx+pqwB2vQhRJcoHy26qGEt+vKkZnY5hB0eitm3ICnhoPxEU1SxQiMoovVcCuk
         7VTXzuaY4vi8oRp49xGn+3vVyqjpyJs+8rptzoGqHCf8hDP9NoXJawX7hvmm98Zr8mOd
         F+U1N2E5EeKGa5nqlyEXzyN6vdb3u958Lja2J9RkiPhChfdnHfSrPzWdRV97l3bhjAo4
         elKA==
X-Forwarded-Encrypted: i=1; AL+hErFhzBFuGfTwnpDixddlbomtDpfL4GIK6T8NDp/IKIYKRLbWoCBaIdvSMBe1ZHQfM0AVruo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9BvkuQiDMsc4RF/uaA6sNAqkng1AFlWlNJmt8EGlx32lvrZVE
	zA3jgeZdgRSYce2U/YRuNTxXwiIdDN9wxxmJoVfwbev8C8akuc40jatS
X-Gm-Gg: AZFdTZfQgOccs76zQAAyRvPDFjY60eAvxuyxt/zUwlGTGqFTHkbfdoA3kEEe2vVj4Ds
	Idtl6QPewc/3Gd+1WXOIPMun2XsEZxHz3VnrjxgiZIYhcOtb+hgGG2jOScy01g2PjmF3tVOw3Ny
	KKeHz+FkV0LGgjqCwaUrUC0Rku8AUK4Ds7HxUuJgWXupbTa9QRVeS7ZSWnG7HsSjmWw3mpehLMg
	T1men3EM8YDA6VP0/3MbFt+0lA82uhZYPDoy9FNzRor5j7SlbPb5aVWHxeHo0tF8XxXY4iEv3bN
	ocoyZUWuc85E9V862RsCeiMlTzwI+DmRP4mqaoKWezKQ1vPUSAvw78+W5YSPKiK8EOG8Md8lVZf
	ezfuC4Vv2dT85hSI0WRylN+EZe9ymEA7yjXeIGsMBBWwIRU5Oy7OONS56Fvl6niHjPUt+rn1fJO
	BGyP4UvJryY5czgqRcQOabTJyEa/KVzeZ4boNwa7kYqEYnPZZ/hak6V3JZxitFpD9s6Y+wQzcDb
	w35NLFQVQ3BHGbtKJZtqfOtzb7BVgQ3eSt1VU1MdK1i8U3uHHADs0B2a2Gf44gD+CA0UFrZFxyb
	w2HJtpbTwHgc5w4ZRJj4dumjHpHe
X-Received: by 2002:a17:902:ea01:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f1ba1e4332mr21589685ad.43.1796397115939;
        Fri, 04 Dec 2026 07:11:55 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7964777sm14078995ad.67.2026.12.04.07.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v7 0/2] vsock/virtio: reduce RX per-packet socket overhead
Date: Fri,  4 Dec 2026 15:11:01 +0000
Message-ID: <20261204151103.113676-1-physicalmtea@gmail.com>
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

Patch 2 retains one socket lookup reference and socket lock across a
bounded run of established STREAM/RW packets for the same socket.

Performance:

The measurements below cover both patches. Throughput uses vsock_perf as
the host sender and a custom single-threaded blocking receiver in the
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

Jia Jia (2):
  vsock/virtio: split socket lookup from locked RX processing
  vsock/virtio: amortize RX socket locking for stream packets

 include/linux/virtio_vsock.h            |  22 ++
 net/vmw_vsock/virtio_transport.c        |   7 +-
 net/vmw_vsock/virtio_transport_common.c | 310 ++++++++++++++++++++----
 3 files changed, 285 insertions(+), 54 deletions(-)


base-commit: 8df0638138d3e0344fd1fb36cf2d1ca1cf5028f0
-- 
2.53.0
