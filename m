Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831490;
	b=atG4HafKE5befP5+4B6ylbtomnI90cHu1l+5VSgIozucOklnpSXKQGro9KxSanJaL3np
	 d8Qi5i6spW5BPL+ifAnkObMMo7JADIJlYK3hRvPy/RpvmgbiCyD5eGlI0jGeusV4329Zh
	 qEYv5jyFsTUEmIxJQRLzRNNYF3qZRknW75GjEfvb93Q3AeddB+dCZ824Z27ITYSSG35oX
	 8BxFzn/c5To9DUl4ZSAbxiCHIoxWYeUSbXQn3M7cnGEQq5l27bTV3C9DhxGIr4KuEVARr
	 ayE18/YouVLgsSzTwt95hR9aHf3YDeGh0u1/RF8xA1+2z5i5WO6MgKd/UET2oF7sjyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y6j3o/zISC+mxoXc6CuFD4h1Tf64CIsELDYbl6j4AVQ=;
	b=ihRVVxiApus86TIPgwQlYvDc8Cf60Mqyd1GJol+QUheYMvx12z/SA0emns+eSkDCk76j
	 n7Wy5n6AkKJj84Fj5oG5vtokwVky8EpBurAAGKDD45h1DP8T8Bcy8mNUoZhap/WWvUA8o
	 jvBcGZ0I44QjV8maiZBADd1CCIabIltLqH5cnVJLNOPURgshq18CGHL6f7MkTa+ZEJ6Sx
	 BdOFsmaI4PkJt82CT4aqFMJw4AHFsBAzuYlQik34+zLIf1a8F4qA5K8Y/F1gO8zX+yLF4
	 PaJkfO568BrIKMsBGP3twxWMHYA9K+HUir7Mvtl6rGM5z5kNp7n13pZWv3AJNi3VTxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QAYmDbWo;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9624F606A330
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9624F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QAYmDbWo
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso15412485ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796831490; x=1797436290; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6j3o/zISC+mxoXc6CuFD4h1Tf64CIsELDYbl6j4AVQ=;
        b=QAYmDbWoOvKv/UYIMnsVmaE4PZQwAXT3ypNgYE2Yh9YiwbovRVbtDdIS/A5wyh6xBZ
         YJEl3pZpnFz1dujb0yUBxIhm9tqEPESu02jUmZqYUgV125JnItxOBuKzXq6JJGzWY6IU
         xVAL8/iNnmrx853WQdQwZnXypv317xLZDqos+3tgIupv/NudZ68biNA+wCQ36ep7238/
         8qUT8cqT1LVux7dGAWxiY3dwyQP14CIuj+nyroLqR0kboWl7ZHgfWsrK7Xn90n4LCDxg
         TRDZcfPWPgN9GfQe3fC2GUdX6rz2wNZbSue+Cg+xriAb2E3rIdxtE8pJVerFyMDFjJp6
         0i4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831490; x=1797436290;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6j3o/zISC+mxoXc6CuFD4h1Tf64CIsELDYbl6j4AVQ=;
        b=G9naObOGzBUrn34MXKdyuS91p0S4Jbi7jKZ2idonEe2g9VUfw37PxMW5625+p7Z8Fa
         aLZnsO49r2Z3nDLTenim7NJkt+PELIkoFSB1qtP0R6dN8o8WfVwfw+aV+j9Mwzp9Tkg2
         XyLYYqfznnzbn50wx5R60ThkWuT5ANeuiVagFGhbS9xJJYpDS2K8zOV68rtNQV2nQZON
         QTkrWwqtvV0feF5QoMpMpY71ShGXCP/qse2K8/0UEHpZSm60mVnzGXKY1nPvRQPS8t6I
         ku2LC+h9fGfuQe75A5U5Upm1GE63+r/aN1AV6MMTpmOPgxUdiumP+ytlHeiBBcLrf0ST
         eTzQ==
X-Forwarded-Encrypted: i=1; AL+hErH9i6VE2jlWPlimnkLjKDikrAI4R+8e4ZnmYByfTkx/wqtn3Udx+v2YOSR8rDpWqREjTFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSa8bYZRJuVvtjkxcneC43WVzd0PmuZZFC5m1AD57ZxLjCIwxd
	qgWtn/dPTTDjGNQUEAgjSrcScHp8K7ADowjVYxTCHM/AOxwVkl4g+xsAOHabX1+WBNWLjGHVbFV
	VTxpAyaZkADadu3fR3f8LEQ==
X-Received: from plbl8.prod.google.com ([2002:a17:902:eb08:b0:2f1:2b52:80c2])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:cece:b0:2f0:5e4a:deeb with SMTP id d9443c01a7336-2f42c56ff75mr32883335ad.47.1796831489814;
 Wed, 09 Dec 2026 07:51:29 -0800 (PST)
Date: Wed,  9 Dec 2026 15:51:23 +0000
In-Reply-To: <20261209155125.244575-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209155125.244575-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209155125.244575-2-jthoughton@google.com>
Subject: [PATCH v2 1/3] vfio/type1: Check iommu_unmap() return value in vfio_iommu_replay()
From: James Houghton <jthoughton@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, 
	James Houghton <jthoughton@google.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In vfio_iommu_replay()'s error unwind path, iommu_unmap()'s return value
is ignored before calling vfio_unpin_pages_remote(), and pos is not
advanced after unmapping. While iommu_unmap() is not expected to fail on
a valid mapping, if an IOMMU driver ever fails to unmap or only
partially unmaps the range, pages still mapped in the IOMMU would be
unpinned, and returning 0 would cause the unwind loop to spin
indefinitely.

Check the return value of iommu_unmap(), WARN_ON_ONCE() and break out of
the unwind loop if nothing was unmapped, only unpin the pages that were
actually unmapped, and advance pos by unmapped. This matches the error
handling pattern used in vfio_unmap_unpin() / unmap_unpin_slow().

Fixes: aae7a75a821a ("vfio/type1: Add proper error unwind for vfio_iommu_replay()")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index f7addfbe1aab..bdefd1d02194 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -1919,7 +1919,7 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 		while (pos < dma->size) {
 			dma_addr_t iova = dma->iova + pos;
 			phys_addr_t phys, p;
-			size_t size;
+			size_t size, unmapped;
 			dma_addr_t i;
 
 			phys = iommu_iova_to_phys(domain->domain, iova);
@@ -1938,9 +1938,13 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 				i += PAGE_SIZE;
 			}
 
-			iommu_unmap(domain->domain, iova, size);
+			unmapped = iommu_unmap(domain->domain, iova, size);
+			if (WARN_ON_ONCE(!unmapped))
+				break;
+
 			vfio_unpin_pages_remote(dma, iova, phys >> PAGE_SHIFT,
-						size >> PAGE_SHIFT, true);
+						unmapped >> PAGE_SHIFT, true);
+			pos += unmapped;
 		}
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

