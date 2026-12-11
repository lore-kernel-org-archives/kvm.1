Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017249;
	b=si5zJGdGgW7b+587fSJX0HtE7KfKrhHxIozAm1KPvQSI7mCIoIWtO77FWhY48/1acRBr
	 u3m+t+YuO0/765nkaa5ipOiBJBaY0Ej4aD9SQf91mvY9PND1Y6jhsSg1ZQY69LrGqnnob
	 msxRY8Yh9vLXJbidt7uqPz7kaK/Q1meVXzDNuqWJQ4p1H0ESRGt0XoFDGD3Pvtmu/N3pU
	 WL7U9xA4MrBgK7fuViHbcTB+Icfzv5nki5QRiSaF1fS+dWR9EpC2JNM0Qa2tRzSVoLUrZ
	 Aj6Hi/knw8MwR8jtyxRsz0QlrwQp44sDYbFc+EtBxwPCEHNZNjqK+GbuePfSNWZT1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GFLo//a35CFqqpFGXu6tSsI9SCrvjd+xTXATLZIb7bs=;
	b=0N+INAnywx/Hf8bBGMsghO6TAYTVigVyo2ev9P8eFHBLj3/WbgH3c6Er0nJhccMBnCna
	 rQBtpy4OWyEqfQ/NJw57HQpbdxPKzGknOXopTp0h34LjoBS4ptvU6kIIrZJP+szRbVGZQ
	 HIIhGIgaroFal/DMLPNA8K1NefzifDMEKu1+XAdkW+VC4ySwZI2oz78FUlkK3OZTMRqdG
	 ZGSuWdTp8kyaug+I1ZNEeHOnPV8u91vIi1YEcSFaOY1NzMhb6Zi08OBjI/+p24ScntxhU
	 fbWeFrBc+WurDh7lk8jIEz3022232Sx8phMCLMo/9n7Nb7P0NrR8Dqv2FMNrhx5xXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pu0MhmnC;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF665606A327
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 19:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF665606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pu0MhmnC
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38751f8cc15so2766490eec.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 11:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017248; x=1797622048; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GFLo//a35CFqqpFGXu6tSsI9SCrvjd+xTXATLZIb7bs=;
        b=pu0MhmnCePWeEZZMqSgzqfi6s2S3MvYtiJiejeEdGOF+RXIcWUf3qILBzIa+SEE3U0
         6dPvc1/HAOj3VqEIjDfbVE/o8JU2a29wsX0toVGEzMRtFa+s+IXTkRO6ovKzyOVRiuP3
         ur6RPVMz/+n0deRwjsQBdrKQCgfrBilIQxOdEmzlO04VbOdU9ruNh76st9I9esPpxNSz
         S7mB154cCHwaAIqsllJhU8//uWipiGNCsoRbT3GEdL/zyW4Jd40DX8OZReustVjPR/G5
         DGP20okOEk/o+8PxlwuR7UMynpw0/i0dcF6BcBoSsTW1pxbOaPGgiUc4XUEMBg8971iR
         IWbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017248; x=1797622048;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFLo//a35CFqqpFGXu6tSsI9SCrvjd+xTXATLZIb7bs=;
        b=Hzm+PSKN6uTHuD4h8L8aEnNyPA3mo2HmUQHuFAsqQEgXoXlY8A1FjrN0qgw11stJch
         lNh+/e/8jjCP49pOWBWI2gvqFGqfLqQZZVhOJV1R7SsXh6PKX4BHpKFoQiKEj6fPl1+Y
         6qnKLRopKlhjZx482zRYNQlMSm79MeHex692pmbIfuY2XgYzxJPEFN7CJaHrCrilLfLf
         bjjoJImlmkW1mgCvc5l++aBu1FQWos8WNTjqfX7W/7UzZHdvCxsjho5SYk1dj4n34xBj
         ULVALReGD65Urltcq45YvbfzLJgdvZD4ULWdOVHXPyW4/m5UJQbcu68r2wlD7bFwBy0H
         1vxA==
X-Forwarded-Encrypted: i=1; AL+hErHwzl0sB2JVuidEwojazevn0WAIknai5r+jirT6X5fB41vNE3FsdxESQWeUDzLhcEbsRR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Ez64eT0tEOmVeN/GJW1j1i7tqYs/FiOoY3y0UtJsBSlanEC9
	ub/NFpKCY4PwQVkn3Qs6nQHH/TKFidSMAncte+9cqgtInWJTfKYKB4MLQzmpUEyVWWMY4TyuNcw
	yiLDG1TaaTZs5NBwRUY1Yw5+NQQ==
X-Received: from dybvz2.prod.google.com ([2002:a05:7301:7a02:b0:386:a06c:3241])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:324d:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-389e3652195mr3893139eec.27.1797017247445;
 Fri, 11 Dec 2026 11:27:27 -0800 (PST)
Date: Fri, 11 Dec 2026 19:27:26 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211192726.1529908-1-almasrymina@google.com>
Subject: [PATCH v1] KVM: SVM: Use apic_map in avic_kick_vcpu_by_physical_id()
From: Mina Almasry <almasrymina@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, 
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Maxim Levitsky <mlevitsk@redhat.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, Sean Christopherson <seanjc@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jim Mattson <jmattson@google.com>
Content-Type: text/plain; charset="UTF-8"

Use kvm->arch.apic_map under RCU in avic_kick_target_vcpus_fast() so
avic_kick_vcpu_by_physical_id() resolves a target physical APIC ID to its
struct kvm_vcpu in O(1) via map->phys_map[], matching
kvm_irq_delivery_to_apic_fast() and kvm_sched_yield().  Fall back to
kvm_get_vcpu_by_id() if the map is missing, physical_id is out of range,
or the phys_map[] entry is unmapped or aliased to preserve identical
lookup semantics.

When (x2)AVIC hardware encounters a non-running target vCPU during IPI
delivery (AVIC_IPI_FAILURE_TARGET_NOT_RUNNING),
avic_kick_vcpu_by_physical_id() currently looks up the target vCPU via
kvm_get_vcpu_by_id().  kvm_get_vcpu_by_id() only has an O(1) fast path
when the target vCPU's vcpu_id equals its vcpu_idx.  On multi-socket
guests where the VMM aligns per-socket APIC IDs to power-of-two
boundaries (for example, a 480-vCPU guest with socket 0 at APIC IDs
0..239 and socket 1 at APIC IDs 256..495), every vCPU on socket 1 has
vcpu_id != vcpu_idx.  As a result, every incomplete-IPI VM-exit
targeting a socket-1 vCPU degrades into an O(N) linear walk over
kvm->vcpu_array via xa_find_after() / xas_load() (and up to 16 * O(N)
walks in x2APIC logical mode).

Checking target_apic->vcpu->vcpu_id == physical_id before accepting a
phys_map[] hit and falling back to kvm_get_vcpu_by_id() handles edge
cases where phys_map[] may not map physical_id directly, such as an
xAPIC-mode vCPU with vcpu_id > 255 without KVM_X2APIC_API_USE_32BIT_IDS,
xAPIC ID aliasing onto phys_map[(u8)vcpu_id], a target vCPU whose APIC
is hardware-disabled, or a transient map update before an AVIC inhibit
takes effect.

Discovered via host CPU profiling on a dual-socket AMD EPYC Turin host
with x2AVIC enabled running a 480-vCPU guest with sparse per-socket APIC
IDs under high-concurrency TCP request/response networking workloads.
With this change, host CPU time spent in avic_kick_vcpu_by_physical_id()
and xarray traversal dropped from 14-29% of non-halt host CPU cycles to
~0%, improving 10,000-flow TCP request/response throughput by ~65%
(1.97M -> 3.25M transactions/sec, mean latency -39.6%) and 1,000-flow
TCP request/response throughput by ~60% (2.02M -> 3.23M
transactions/sec).  KVM APIC selftests (recalc_apic_map_test,
xapic_ipi_test, max_vcpuid_cap_test, xapic_state_test) pass on AMD EPYC
Turin with kvm_amd.avic=Y.

Fixes: 7223fd2d5338 ("KVM: SVM: Use target APIC ID to complete AVIC IRQs when possible")
Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Cc: Jim Mattson <jmattson@google.com>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
 arch/x86/kvm/svm/avic.c | 51 +++++++++++++++++++++++++++++++----------
 1 file changed, 39 insertions(+), 12 deletions(-)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..ffdb4a3733f7 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -502,23 +502,45 @@ static void avic_kick_vcpu(struct kvm_vcpu *vcpu, u32 icrl)
 					icrl & APIC_VECTOR_MASK);
 }
 
-static void avic_kick_vcpu_by_physical_id(struct kvm *kvm, u32 physical_id,
-					  u32 icrl)
+static void avic_kick_vcpu_by_physical_id(struct kvm *kvm,
+					  struct kvm_apic_map *map,
+					  u32 physical_id, u32 icrl)
 {
+	struct kvm_vcpu *target_vcpu = NULL;
+
 	/*
-	 * KVM inhibits AVIC if any vCPU ID diverges from the vCPUs APIC ID,
-	 * i.e. APIC ID == vCPU ID.
+	 * KVM inhibits AVIC if any vCPU ID diverges from the vCPU's APIC ID,
+	 * i.e. APIC ID == vCPU ID.  Use kvm->arch.apic_map for an O(1) lookup,
+	 * falling back to kvm_get_vcpu_by_id() if the map is missing,
+	 * physical_id is out of range, or the phys_map[] entry is unmapped or
+	 * aliased (e.g. an xAPIC-mode vCPU with vcpu_id > 255 without
+	 * KVM_X2APIC_API_USE_32BIT_IDS, xAPIC ID aliasing onto
+	 * phys_map[(u8)vcpu_id], a hardware-disabled APIC, or a transient map
+	 * update before an AVIC inhibit takes effect).
 	 */
-	struct kvm_vcpu *target_vcpu = kvm_get_vcpu_by_id(kvm, physical_id);
+	if (likely(map && physical_id <= map->max_apic_id)) {
+		struct kvm_lapic *target_apic;
+		u32 idx;
+
+		idx = array_index_nospec(physical_id, map->max_apic_id + 1);
+		target_apic = map->phys_map[idx];
+		if (likely(target_apic &&
+			   target_apic->vcpu->vcpu_id == physical_id))
+			target_vcpu = target_apic->vcpu;
+	}
 
-	/* Once again, nothing to do if the target vCPU doesn't exist. */
-	if (unlikely(!target_vcpu))
-		return;
+	if (unlikely(!target_vcpu)) {
+		target_vcpu = kvm_get_vcpu_by_id(kvm, physical_id);
+		if (unlikely(!target_vcpu))
+			return;
+	}
 
 	avic_kick_vcpu(target_vcpu, icrl);
 }
 
-static void avic_kick_vcpu_by_logical_id(struct kvm *kvm, u32 *avic_logical_id_table,
+static void avic_kick_vcpu_by_logical_id(struct kvm *kvm,
+					 struct kvm_apic_map *map,
+					 u32 *avic_logical_id_table,
 					 u32 logid_index, u32 icrl)
 {
 	u32 physical_id;
@@ -543,7 +565,7 @@ static void avic_kick_vcpu_by_logical_id(struct kvm *kvm, u32 *avic_logical_id_t
 		physical_id = logid_index;
 	}
 
-	avic_kick_vcpu_by_physical_id(kvm, physical_id, icrl);
+	avic_kick_vcpu_by_physical_id(kvm, map, physical_id, icrl);
 }
 
 /*
@@ -556,6 +578,7 @@ static int avic_kick_target_vcpus_fast(struct kvm *kvm, struct kvm_lapic *source
 	int dest_mode = icrl & APIC_DEST_MASK;
 	int shorthand = icrl & APIC_SHORT_MASK;
 	struct kvm_svm *kvm_svm = to_kvm_svm(kvm);
+	struct kvm_apic_map *map;
 	u32 dest;
 
 	if (shorthand != APIC_DEST_NOSHORT)
@@ -566,6 +589,9 @@ static int avic_kick_target_vcpus_fast(struct kvm *kvm, struct kvm_lapic *source
 	else
 		dest = GET_XAPIC_DEST_FIELD(icrh);
 
+	guard(rcu)();
+	map = rcu_dereference(kvm->arch.apic_map);
+
 	if (dest_mode == APIC_DEST_PHYSICAL) {
 		/* broadcast destination, use slow path */
 		if (apic_x2apic_mode(source) && dest == X2APIC_BROADCAST)
@@ -576,7 +602,7 @@ static int avic_kick_target_vcpus_fast(struct kvm *kvm, struct kvm_lapic *source
 		if (WARN_ON_ONCE(dest != index))
 			return -EINVAL;
 
-		avic_kick_vcpu_by_physical_id(kvm, dest, icrl);
+		avic_kick_vcpu_by_physical_id(kvm, map, dest, icrl);
 	} else {
 		u32 *avic_logical_id_table;
 		unsigned long bitmap, i;
@@ -611,7 +637,8 @@ static int avic_kick_target_vcpus_fast(struct kvm *kvm, struct kvm_lapic *source
 		 * to at most one vCPU.
 		 */
 		for_each_set_bit(i, &bitmap, 16)
-			avic_kick_vcpu_by_logical_id(kvm, avic_logical_id_table,
+			avic_kick_vcpu_by_logical_id(kvm, map,
+						     avic_logical_id_table,
 						     cluster + i, icrl);
 	}
 

base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.56.1.987.g2ec0ab4260-goog

