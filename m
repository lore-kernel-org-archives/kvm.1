Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461558;
	b=rrdKuwiZq9Fh2G5Z+ftoOm6tjDU2vPYbziftEmfMCkST4EgIaWXRjTwbN2GIEiF+g0On
	 XjtFIGzG6YDFqpFzN+genGPdTHxDip4KGtuPwxg/msuzVBrBqYeCKS+nIygf7mAGklyfi
	 l+8wBhL3BjSOEQVncchxnP44lPp5VTllxFSuocPebOALyGIx8sgukH9swGRDVkbTuHLXS
	 mNpWSrI11VnIelQoLhKjyAhMd/lLoga/XHpFh4lA307G2JDkKi+2VlybkV6ACwHm5vJrq
	 6cMQtRax8NUSG3YtPFpLsCkgUCXAgviTwdM88xcxKwJG3Y2CbbE5GMlIbmmZHRq00LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
	b=Y0WDz6Xgh201SlDrxDwVNb9Bj9dGnSkSOcGIeJh9rw7KmIevHPlYuaqyR++m66xMK/0m
	 AENychNkOAn84GVRJnMijGPv3EPD9msT1O6LhfbyTIFL9AKuCwNbqxxVYSnaE9n2w23ZB
	 p7OUe7cvVUWXwrevpifauvrOjHxv6XbJQJkOujMYVWzdZs15KAxnW4W71UiOU9rA7TlMK
	 1eNW27jm8aF1hDFqP43gInVhMwDZ+v7zOv/sHxOoczps+qJc4GD9VvEU/Cevda4AFy/1e
	 h0kUl9EQo2GclseHv6ZzgVJokOSwqE6hBNL5S+woaaqBRekuxWnuGSi/gt3bGiNitTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i/l8Y6nI";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE50606A32F
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 22:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i/l8Y6nI
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dc57e2a3f2so204431b6e.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 14:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461557; x=1798066357; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
        b=i/l8Y6nIgNxNVR+Pg/HyThMCR6B6ZK+l+RIUwSmb5tXDTe6hdUU48Fynod/HpWA64h
         O39IAWDa3Q2aTDqqgkCRGUfI4+KKA9otM7AbshsiKWjCIfN0tLjsusnJh02gAPkvKYPH
         MW6MNAKmxiMpHnHt2DjPGztr9YTrq9tXalpJyR4G01+t2durb0ct/uvKTqANqr8bGlAN
         lQmf/QhXWkyOq5gSSiDaAk2bb2uW5zBPpiU7MXCXxOP9kS298sOPsB+yuTsD76HiUbEB
         WHQ3poJaaSrWyclkTfTrscQSGJwXzDD7Wt6+Q6vfF3lyb4qhcpy+NKQ9Dffe9DlcTIaa
         jaOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461557; x=1798066357;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
        b=Z7WCR9YQ40FWfm17WQkJO4onmRDefR+yr7h4CC0L3e8Wuy/AFkp2OB4+oNmHC3rlyB
         Zhmq7ro9TFC+L+cxTZ5oDlb/4ndpoc4GPxB5uX+hbibO6k9NumwxrQWczetA2W4TrQms
         hqVNJkHv1JDo0rwNgNiWoGKu8TO/UNBLGNu73Bwjzf8ZvPoXi/rj5GsHY6jgJROQsnvp
         IpwRd/18aFgCnRP+FkbInpvVqnRFOLXltFB0gxYs9z3N796/xLYjLbh3OPMeRA+5BOjH
         M21Hhg4PUrtqDr3fIsSBW/qV+AIf3WkUIgfvZjcfrnY65Hu2w6BkuVj12t8PT0g0KA9Y
         EGEQ==
X-Forwarded-Encrypted: i=1; AL+hErGTPntTgXHJCnROxBsTtYSM+rNOG0shLQgiB9pakoBzw7QqSpayK4iYgBogm4X4S0MS4k0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGcz5+MPWbBoW0C8LTOW7w861I0wqlsvlsc6m/pYLLEewQkWRq
	RCaiw3Sq0n1OrN7u91Fn2coMQU9Tf8W1ODLnIB9Oq/eWzCiDPWRc+oAW5UXkbkRgmhUCwVKpNl0
	mVLPQLQ==
X-Received: from ioben29.prod.google.com ([2002:a05:6602:3f5d:b0:9ea:3f2b:3781])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:3448:b0:580:36ec:ef5b
 with SMTP id 5614622812f47-5824266ffcemr2986915b6e.29.1797461556520; Wed, 16
 Dec 2026 14:52:36 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:14 +0000
In-Reply-To: <cover.1797456751.git.avagin@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216225235.1537849-1-avagin@google.com>
Subject: [PATCH 1/3] LoongArch: KVM: Disable preemption while updating
 steal-time cache
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
	Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
Content-Type: text/plain; charset="UTF-8"

kvm_update_stolen_time() runs from kvm_enter_guest_check() with
preemption enabled while vcpu_load() has registered kvm_sched_out().
If the vCPU thread is preempted during kvm_update_stolen_time(),
kvm_sched_out() -> kvm_arch_vcpu_put() invokes
kvm_vcpu_set_pv_preempted(), which also accesses vcpu->arch.st.cache.

This creates two races on vcpu->arch.st.cache:

1. Preemption inside kvm_gfn_to_hva_cache_init() can expose a partially
   updated cache to kvm_vcpu_set_pv_preempted() (e.g. updated generation
   with a stale memslot pointer on a memslot change, or updated gpa with
   a stale memslot once kvm_gfn_to_hva_cache_init() updates *ghc via a
   struct copy), causing a stale memslot dereference or an out-of-bounds
   set_bit_le() in mark_page_dirty_in_slot().
2. Preemption after kvm_gfn_to_hva_cache_init() succeeds and before
   mark_page_dirty_in_slot() can let kvm_vcpu_set_pv_preempted() fail a
   re-init and set ghc->gpa = INVALID_GPA, causing
   kvm_update_stolen_time() to pass gpa_to_gfn(INVALID_GPA) to
   mark_page_dirty_in_slot().

Disable preemption around updating and snapshotting @ghc (hva and
memslot), and pass the snapshotted memslot and local gpa to
mark_page_dirty_in_slot(). The memslot remains protected for the entire
function by the SRCU read lock held in kvm_enter_guest_check().

Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
Cc: Bibo Mao <maobibo@loongson.cn>
Cc: Huacai Chen <chenhuacai@kernel.org>
Fixes: 9b486cdd032a ("LoongArch: KVM: Add paravirt preempt feature in hypervisor side")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 arch/loongarch/kvm/vcpu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
index 76afd386abd2..32042e65fa12 100644
--- a/arch/loongarch/kvm/vcpu.c
+++ b/arch/loongarch/kvm/vcpu.c
@@ -155,6 +155,7 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 	u64 steal;
 	gpa_t gpa;
 	struct kvm_memslots *slots;
+	struct kvm_memory_slot *memslot;
 	struct kvm_steal_time __user *st;
 	struct gfn_to_hva_cache *ghc;
 
@@ -164,15 +165,24 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 		return;
 
 	gpa &= KVM_STEAL_PHYS_MASK;
+	/*
+	 * Disable preemption while updating and snapshotting @ghc so that
+	 * kvm_sched_out() -> kvm_vcpu_set_pv_preempted() cannot observe a
+	 * partially updated cache or invalidate it before we read its fields.
+	 */
+	preempt_disable();
 	slots = kvm_memslots(vcpu->kvm);
 	if (slots->generation != ghc->generation || gpa != ghc->gpa) {
 		if (kvm_gfn_to_hva_cache_init(vcpu->kvm, ghc, gpa, sizeof(*st))) {
 			ghc->gpa = INVALID_GPA;
+			preempt_enable();
 			return;
 		}
 	}
-
 	st = (struct kvm_steal_time __user *)ghc->hva;
+	memslot = ghc->memslot;
+	preempt_enable();
+
 	if (kvm_guest_has_pv_feature(vcpu, KVM_FEATURE_PREEMPT)) {
 		unsafe_put_user(0, &st->preempted, out);
 		vcpu->arch.st.preempted = 0;
@@ -195,7 +205,7 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 	version += 1;
 	unsafe_put_user(version, &st->version, out);
 out:
-	mark_page_dirty_in_slot(vcpu->kvm, ghc->memslot, gpa_to_gfn(ghc->gpa));
+	mark_page_dirty_in_slot(vcpu->kvm, memslot, gpa_to_gfn(gpa));
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

