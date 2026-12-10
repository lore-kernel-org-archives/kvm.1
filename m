Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928787;
	b=FVTYVnlXM6mcEC5OvwyoXum3z672IpGFpQmX23YzZ6Y4Rc9hBUqVKRqM+vabNHlqfDC3
	 /O7Bn5AuoNAByAP+xoAtIsWE/oldkTLLlnr4vhcEt9bYXUFJP/mqwU4bqeOzKY6XbeJKu
	 R8fP4LM5IFW9g7ICsBqD9P9X7HsyIGOrSdh9n1K3MXx550M4mwD/YMXuuXn2L8mXa/xoN
	 Y9FZow/8EK1MQ6vhuzX7LvcPUGSo/Fn4tPqotwvfhRYcwmWNC4YiqaTSzibQ0cI+NFrVu
	 mbu1aWVUNUjUs9M1pCYQTrVOfxJcdvRH0kCg9zv8MpR2nUuqfsvqqO5Ck1UX8vGs5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
	b=dDqiKNU8cZ2NRe3XGzxzDa3Rtj03t0jMJhodyEeCWuWcmze/J4lxOGfBB3SBhnbFW52k
	 CxWLhJwGJMVrC19vMMdv4NITpWFH02uZfTHEoS+RS13lCKLyQJqpDmFHQOltmkGUBjVhq
	 HHehadGw9vPdBfD1gKanGFFA6ebQy6GcyVCnYp1h6QIodsOCCxTiR2kvTvsZabSEFTAAP
	 6I8jyhoO+ualGN9FN72keXn/Mn6f0IEgQA+ear57z9w6mCUQa+ErlIR5sUG13lYnFrRrT
	 b1pGtbnrX56PmogkMb4XSyIqF9I1YeNkw0JQ09pDnyLKgK5YQ415UCdtre24XKImJaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOChbSJY;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F7A606A68A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 18:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F7A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOChbSJY
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc20334795so1508185e9.3
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928785; x=1797533585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
        b=aOChbSJYRd6kH0CUVzpFKkjqliowBQ3vH11P7zt8wBgNdZ7VIPUIJOYqW+E8NXltHz
         S3vA7+sgfDfHfUCyIowau2+IMSNTLpDEIm1jNvupm4Pj0VXqheAGPro0SRbpsBym7MsJ
         /ubnDmxYUaqkIuPzbIydFay69Mc0gcS9XQuRFCMwlTMWbRTU7LRZ8lTZdrvPG4kiqBue
         J3H15CZHgpCKB1nF+6Rh6hp94mtNdLD6g/W57P1scwkTX1HcpAJ93XkqOymTHDyyIPOF
         DchuFv9j3jeZSL6f/z4bpTjg4jMcqxFGhTI2YUPJtoCHPAT3J81Vt2rwwJu2yPUwcr6S
         v+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928785; x=1797533585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
        b=cV9h0ld7vmxljqNVU1kPZub7vcui/F3OZjrfsEpCHJFGZ7/Bv5GbZKVhrtBrZSE5wa
         rTWGsz7LaJhefjZMOhlRs2jC6Y04RkvMaiYx2Fm6VbEVxWJWVlyqJyTHGFMA/52wnOKU
         NiGuj++6eMyPXH8hqyzdVZkiUzOTEPl1ha6Fi24gUTUkxtjhTTaeBHZFTZIbBwvhX2In
         Tz7A40Ij/wGnSfBI+4KNUVPvrqwsqi722dr8vU7WaJI7I9wPV58cirqsjklzi6h/bJpQ
         sPkKo3lqev9dsBTEVGJvaLWg5xoDFDrxL3LIHdSAJ26ZShNwQ9tCBs9AvmXvSFanutDC
         9S4Q==
X-Forwarded-Encrypted: i=1; AL+hErEw/odyvxy8DBbXfUrDTiT8XyJC3ifAmghKVSNaJ1+YP2U75y19m4UI+Xe8mZb/f5wf93k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T5RUiMhVXv1e6xfMI4reO4bMwlcjAIDj+t2Pv9JDw03shNuck
	oEWv+Qd9yVsGYCTwCAZ9ERuFJogLrdArouHgsQ65l6tqEuoj8Er/0nj3
X-Gm-Gg: AZFdTZeTVwoa20ugOVuNy8XkMs5PeuftuiQ2P9hbw873QFR8UX2hrq/kftzD7W41qpL
	sKgCsvHU6OadmTb4Ou0vXnZX2MFw1kOaUsKNQ7/c4hqHHDQSIIOatf0FgVlb+GjVi6WOpu17NNZ
	H6/92b86KeIDLePOwcsQfa08KeRp/nCySVC3K/rfNaVQWY2Bl3ueH1LdQ7+6C3nrQ09z+joge+p
	qkH1iMxxhrhT4etgkS42p6e+GHGgaJu5/PVlyOEfcH6gxI8fS2zMufBHE4KlMwvA2aC7BLfhZc0
	+IpeABWxTb/fDK78IkNyhDHPAKNPYaWbsCMYhYWfVT/jLa4eQuXDTT6RMRdrICtpIVKq/9G8ATe
	H8L7Y5EqG6v3xiioJdrjwB8pJrV9kjwnrrFyggrUGCz++2T669hvMq0J3DYwuaX1E+6kJSqhB/q
	gVijCvEKxnVoLXInswDdXrQJmUq2eazE5XGb8ayh+9uH3otqefYYW22yp5MkXluyhlBrszh35TU
	V9w9W7uVDVYl8dIQuyJcDQuwhlzB8NXk+1qwZ2J46APymEbU9UenlW++rh2vQU/DIX4h+NIGV5+
	t3fDtkj6SRojg/810rnL4RFK9YvhYFp1WCM=
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr4414325e9.32.1796928785069;
        Thu, 10 Dec 2026 10:53:05 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c66sm3641265e9.3.2026.12.10.10.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:53:04 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] bpf: Add a map_get_pages map operation
Date: Thu, 10 Dec 2026 19:52:53 +0100
Message-ID: <20261210185254.555018-2-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210185254.555018-1-stjepan.poljak@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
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

A BPF ring buffer can be read outside the kernel only by mapping it
into a user process, as its pages are private to ringbuf.c. A
hypervisor can read guest memory directly, so a guest kernel that tells
it where the pages are lets it consume the ring buffer with no copies
and no exits, and with no process in the guest. Add map_get_pages, an
operation that gives the pages mmap() would map, in the same order and
each once, and bpf_map_get_pages() to call it. Like snprintf(), it
fills up to max and returns how many there are, so a max of 0 sizes
the array. Only maps whose pages are fixed for their lifetime implement
it, so that a caller holding a map reference may keep using them; ring
buffers do, and give the consumer and producer position pages and then
the data pages. It gives struct pages, so how they are addressed, by
physical address or through the DMA API, is the caller's to decide.

Signed-off-by: Stjepan Poljak <stjepan.poljak@gmail.com>
---
 include/linux/bpf.h  | 10 ++++++++++
 kernel/bpf/ringbuf.c | 16 ++++++++++++++++
 kernel/bpf/syscall.c | 12 ++++++++++++
 3 files changed, 38 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index ff0436781293..0060f96306e1 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -148,6 +148,15 @@ struct bpf_map_ops {
 				     u64 imm, u32 *off);
 	int (*map_mmap)(struct bpf_map *map, struct vm_area_struct *vma);
 	vm_fault_t (*map_mmap_fault)(struct bpf_map *map, struct vm_fault *vmf);
+	/*
+	 * Fills pages with up to max of the pages mmap() maps from offset 0,
+	 * in order and each once, and returns how many there are, which may
+	 * be more than max: a max of 0 sizes the array. Only maps whose pages
+	 * are fixed for their lifetime implement it, so the pages stay the
+	 * map's until it is freed, and a caller that keeps a reference to the
+	 * map may keep using them.
+	 */
+	int (*map_get_pages)(struct bpf_map *map, struct page **pages, u32 max);
 	__poll_t (*map_poll)(struct bpf_map *map, struct file *filp,
 			     struct poll_table_struct *pts);
 	unsigned long (*map_get_unmapped_area)(struct file *filep, unsigned long addr,
@@ -2918,6 +2927,7 @@ void __bpf_obj_drop_impl(void *p, const struct btf_record *rec, bool percpu);
 
 struct bpf_map *bpf_map_get(u32 ufd);
 struct bpf_map *bpf_map_get_with_uref(u32 ufd);
+int bpf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max);
 
 /*
  * The __bpf_map_get() and __btf_get_by_fd() functions parse a file
diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index 447863ece26a..1283c8b79e52 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -241,6 +241,20 @@ static void bpf_ringbuf_free(struct bpf_ringbuf *rb)
 	bpf_map_area_free(pages);
 }
 
+/*
+ * The consumer and producer position pages, then the data pages, each
+ * once: rb->pages has them so from RINGBUF_PGOFF, and only the kernel's
+ * mapping of them has the data pages twice.
+ */
+static int ringbuf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max)
+{
+	struct bpf_ringbuf *rb = container_of(map, struct bpf_ringbuf_map, map)->rb;
+	u32 n = rb->nr_pages - RINGBUF_PGOFF;
+
+	memcpy(pages, rb->pages + RINGBUF_PGOFF, min(n, max) * sizeof(*pages));
+	return n;
+}
+
 static void ringbuf_map_free(struct bpf_map *map)
 {
 	struct bpf_ringbuf_map *rb_map;
@@ -380,6 +394,7 @@ const struct bpf_map_ops ringbuf_map_ops = {
 	.map_alloc = ringbuf_map_alloc,
 	.map_free = ringbuf_map_free,
 	.map_mmap = ringbuf_map_mmap_kern,
+	.map_get_pages = ringbuf_map_get_pages,
 	.map_poll = ringbuf_map_poll_kern,
 	.map_lookup_elem = ringbuf_map_lookup_elem,
 	.map_update_elem = ringbuf_map_update_elem,
@@ -395,6 +410,7 @@ const struct bpf_map_ops user_ringbuf_map_ops = {
 	.map_alloc = ringbuf_map_alloc,
 	.map_free = ringbuf_map_free,
 	.map_mmap = ringbuf_map_mmap_user,
+	.map_get_pages = ringbuf_map_get_pages,
 	.map_poll = ringbuf_map_poll_user,
 	.map_lookup_elem = ringbuf_map_lookup_elem,
 	.map_update_elem = ringbuf_map_update_elem,
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 60c4d84b9aba..8ddeea8870a1 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -1725,6 +1725,18 @@ void bpf_map_inc_with_uref(struct bpf_map *map)
 }
 EXPORT_SYMBOL_GPL(bpf_map_inc_with_uref);
 
+/*
+ * For a consumer of a map's memory other than a mmap() of it, e.g. a
+ * hypervisor that reads it through the guest's physical memory: see
+ * map_get_pages in struct bpf_map_ops.
+ */
+int bpf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max)
+{
+	if (!map->ops->map_get_pages)
+		return -EOPNOTSUPP;
+	return map->ops->map_get_pages(map, pages, max);
+}
+
 struct bpf_map *bpf_map_get(u32 ufd)
 {
 	CLASS(fd, f)(ufd);
-- 
2.53.0

