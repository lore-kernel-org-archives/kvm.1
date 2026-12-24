Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118909;
	b=fDlRJud8FRBcnPE1F/sDGvmaA8KJ+gM98ejJuiS3fvTEffXEqhCicjk0BLUr3zBVSRyw
	 e5U6pkIh+DdL0KJFz2MuglNE56U34M1ZC1Cew8zSsA0hXWkiZxJBRbVEbvB+IaxFjkgtq
	 gfpzJQn35YI3dhG8vWcfgfTYS7XcREQLrLIvTA41RL6izv4IxiAdQQq60Zo+6dVJWMCqu
	 KutRNzrB8Mq+Gtf6/CBgJEWqja76iZ/azuN8jN2POp2AspYfBxg7kSycxDPwQgm8k6QNR
	 qAPIIng22WU6Ge9K2/ao4jNjTEHGa7lSZ8gohpABEEYzQfK/vLKg1evPLx0LOtNKyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x17Pvy3o2dnJL550QG/cGmo5FQN6CxibC72dK0IW8Xg=;
	b=F//j7+lcBfa3T2lyh+Z2Xn0TX1NJaQdMXahkxdRS3+bYThQUp6sTWO+Gt9hgsO0CC7z0
	 A+wZJVB4Ac/7eeG7JKqFX45IG80mBhbrh5MWdnHqXk+fuzB5EbhMBqjTuhcSgm5qiatqS
	 xtlt23Vw7AQGDEDqUYxm41kQXN5VxnPK0xsO7+WYi4kQRLoW79VPw4EopIpWblZ1OIOq0
	 EVdsWkA2KFUUFdAl8d+bdhwVRykMfzDOWL53JlXy4iwKIiYJVHB+3vQGG8KFi8Y2+852G
	 AJ/xx8105H6PQgqs2Nx1rtTt7q9s+j2R7vlBOmhl/HhMLn/LS5neST5YOv8IYqDUr7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ce6KOH90;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC7F606A320
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 13:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC7F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ce6KOH90
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5510910eec.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 05:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118907; x=1798723707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x17Pvy3o2dnJL550QG/cGmo5FQN6CxibC72dK0IW8Xg=;
        b=ce6KOH90AkDexrWiWhJuFcGbaMjKpQUA31FchZzNvNNoKuzihmCCZ4XzlppTxQBW6h
         59WgDMfNbncGbaoMMLUcHuQ0BDK+Pydvqai9yGNsrQfbGmWKj/m6bu6UwI5LTEd7I4mF
         ZcCffEFdAX1GwmdY5oMTYzE6ShtmAejIxyTMtHiX6vMLfln8R57YjtR9UHkUkyOnHsPS
         fS6dWV7S0xrdTY0ddXEvJWkj9zvoXL925aAGDu4fAQRzl+tHrfim82oqpB+G0gaVXPXc
         XKzMv0vRQkzpBl4WHDlrz/1OcTuZLwea7HMTMUeZ0azGhogFkOinSSYgazZjsTmAriNu
         j0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118907; x=1798723707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x17Pvy3o2dnJL550QG/cGmo5FQN6CxibC72dK0IW8Xg=;
        b=PjGlkIxbPfer/eHVBt6ZSx9DokTQysii7DLG3n5NGa0aZPac1zBhbJrCKoHSl5rMhK
         YK8KQQToF+MyeqxapFwPXgIVwpclp1m2F9S9DPYQNN5Iy9tOoz7Xxd1PFLYTOqPHjsZ8
         AfpotA/ITLza+45SYSqUcGgAkq79NWMYfaQvwUBxKYloi12ZhjRJXvAttz0Y5xwLbkmO
         3JE3wokzbMynzIhHNpxzkbdZDBQcpSvx0+BSveGCJdS+AugnIfZOmbREThHlL9jA61lU
         KYl0kOLgaWE4OarhWj6zLX7SqZW3vyF2X5lETkZZRv0T5E6wlSu68XSVtWpshUNHTCCx
         nGSA==
X-Forwarded-Encrypted: i=1; AL+hErHZ7aJx98xX4xOx9TYr+XL4GO8+5C4h5WjDKX2uORUpZSit8pXUdRMMj1M0hn3Tw8lApVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3IlnO6nKW/3Nes3s0d221vQCOup9CT8F1r7yH+9GNQXYmCNxk
	Xe91SHE1A63WLVGksF0oAc/PKVh6jGLpBBQ1mP1hqLOMTrv0kcpGSF76
X-Gm-Gg: AZFdTZc8yQSIeXGmZ657ZuEntLr/xmaLfm6rHERBXDq2XCrjSdEyP2au0DslbybdweB
	jPCUjl9RiO4l3y03AmSC0TvnKJA+WHV8J/UCZyiXQEiWjcZZvfvGr0+t5kU4TTdMQUvqhC97h6c
	mbWp2l1Pa0HTxAG5QkPOpiUp/Hlr0rIHCqldE1cMZW4XiaTWzfI5ml0WYpYjlASyL7hCT+oqFLA
	d8SxsZCrQ43d89YArz+KVsQjjMyvAuUmF/cGLhVnGPDrG0VSdmRr0uHc1ZIXQ8woAQSHhFfHaL0
	4Fy5kZNCeMltYzoTAK201gey6iVWGqqBhcw6wgCcCQDGWbV+Y5C9jnSzdvmVZFfhqCML6/B3TwY
	TF6uf7IEUEuctj+pNzK2UGf/t1jVwtXbtzei22m7ypC7QkqJCXwPzGohgQxjL9+8qqufVZTwCJr
	mKLWkP2JMQ7xu1IKZidjaFWn5JifROjEgwK9fCYUlgdGaYsql1nEObcn1u45EDz5WOco//nJgKZ
	ntWo1d0SNbp5qM3bEomqRljZ4UFPrAdqnY1RZyPG1lLseSX+3LziogwzsfMvvORAxAsYmJx4lNU
	MmvbyL6UxQX+PmEpqqRTkfZc+n1LfubIz5+fSxyRlzGodI8oWT66tJakMbfq6cZj3U75daAJrCi
	JvRb654QqrlLeiiDCnso17ryz7Gd/5gRkY6OWtCb4/0AqKuHOKAn3ZO3jDQQjqbot6OYkHmDCgC
	A69BYmIplEcl/QEj5NNEw4o1c=
X-Received: by 2002:a05:7301:688a:b0:38d:2379:77c8 with SMTP id 5a478bee46e88-38d2379a3bbmr1341309eec.30.1798118907013;
        Thu, 24 Dec 2026 05:28:27 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:12b:de86:906b:b622:a527:448d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm63650258eec.24.2026.12.24.05.28.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 05:28:26 -0800 (PST)
From: Anirudh Pupneja <apupneja2002@gmail.com>
To: stable@vger.kernel.org,
	gregkh@linuxfoundation.org,
	sashal@kernel.org
Cc: seanjc@google.com,
	pbonzini@redhat.com,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.1.y] KVM: x86/mmu: Move misplaced TLB flush to kvm_unmap_gfn_range()
Date: Thu, 24 Dec 2026 18:42:15 +0530
Message-Id: <20261224131215.76364-1-apupneja2002@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Move the TLB flush added by commit 304310043df3 ("KVM: x86/mmu: Flush TLBs
in kvm_unmap_gfn_range() if the unmap may block/yield") from
kvm_set_spte_gfn() to kvm_unmap_gfn_range(), where upstream has it.

In kvm_set_spte_gfn(), the flush is dead code: the function is only called
for .change_pte() notifications, for which may_block is always false.
Meanwhile, kvm_unmap_gfn_range() still returns with a flush pending, and so
the bug described in that commit is still present in 6.1.y.  If an unmap
straddles multiple memslots, KVM can drop mmu_lock before flushing TLBs, in
which case a concurrent MMU notifier event can complete, and its page can
be freed, while vCPUs can still access the page.

The backport was posted on top of a backport of commit 0a8a5f2c8c26 ("KVM:
x86: Use standard mmu_notifier invalidate hooks for APIC access page"),
which is not in 6.1.y.  Without that commit, the context of the hunk
doesn't match the end of kvm_unmap_gfn_range(), and patch(1) instead
applies the hunk, with fuzz, at the end of kvm_set_spte_gfn().

This fix is specific to 6.1.y.  Mainline and the other maintained stable
branches have the flush in the correct function.

Fixes: 304310043df3 ("KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield")
Cc: stable@vger.kernel.org # 6.1.y
Link: https://lore.kernel.org/r/20261204180423.2168641-14-pbonzini@redhat.com
Signed-off-by: Anirudh Pupneja <apupneja2002@gmail.com>
---
Tested on 6.1.196, on Intel with nested virtualization:

 - A reproducer fails in 20 of 20 boots without this patch, and passes in
   20 of 20 with it.  I am sending it to the maintainers privately.
 - KVM selftests and KVM-unit-tests give the same results with and without
   this patch.  Some tests fail or time out on both kernels in this nested
   setup.
 - No lockdep or KASAN reports from the reproducer or the selftests.

Builds cleanly with KVM_WERROR=y, with KVM_INTEL=m and KVM_AMD=m.  Not
tested on AMD or on bare metal.

 arch/x86/kvm/mmu/mmu.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index e3edbbf9cfb1..90a4dd6925df 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1541,6 +1541,21 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	if (is_tdp_mmu_enabled(kvm))
 		flush = kvm_tdp_mmu_unmap_gfn_range(kvm, range, flush);
 
+	/*
+	 * Immediately flush TLBs if a *future* invocation of the current unmap
+	 * operation may block, in which case the pending flush will be dropped
+	 * due to starting with "flush = false" above.
+	 *
+	 * TODO: Plumb @flush around common KVM so that pending flushes can be
+	 *       processed if and only if KVM actually yields, and so that this
+	 *       code doesn't rely on may_block being constant for the entirety
+	 *       of an unmap operation.
+	 */
+	if (flush && range->may_block) {
+		kvm_flush_remote_tlbs(kvm);
+		return false;
+	}
+
 	return flush;
 }
 
@@ -1554,21 +1569,6 @@ bool kvm_set_spte_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
 	if (is_tdp_mmu_enabled(kvm))
 		flush |= kvm_tdp_mmu_set_spte_gfn(kvm, range);
 
-	/*
-	 * Immediately flush TLBs if a *future* invocation of the current unmap
-	 * operation may block, in which case the pending flush will be dropped
-	 * due to starting with "flush = false" above.
-	 *
-	 * TODO: Plumb @flush around common KVM so that pending flushes can be
-	 *       processed if and only if KVM actually yields, and so that this
-	 *       code doesn't rely on may_block being constant for the entirety
-	 *       of an unmap operation.
-	 */
-	if (flush && range->may_block) {
-		kvm_flush_remote_tlbs(kvm);
-		return false;
-	}
-
 	return flush;
 }
 

base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
-- 
2.43.0
