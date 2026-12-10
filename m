Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932992;
	b=zuQIO7Xyy2HUXPfy0B60fMkak/Bvf3Q3jXGCCk1WxmlVeP/n5P855Jkk6E+IjX/80wph
	 1BKlCr31qZqBXl84rSu9HqD+9Jt2pk5qSxQdD6lAYyEmfHcO4gN5E1Vw4n4NmAPfhr/Gx
	 uEhur+keQvBuCojaHynzSiuYJ4HP/7w3LyWeCI2QIRvGmIi2C9r1+3ApK9Txr2N7dSEl7
	 /2Y2kTrT89t56R1sxvd+/zOJ7yJHTtQkpJUXe3Ccq1YbpfJOMz1d8fZs5sjQ4BLQs/szL
	 Rsh4pagtv+TH4dbO85busD0AIijw3s2KFMvMB+bPZ0TlogUJnzfDom1OWZB3JQemi1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0vtLbLfpM7dTiudTVJtenqsxf88oEkBx76QAe0hSnNw=;
	b=VXpcLn0nMz9TSazLmx+WJQvdYWohTbl1QlQUUwzg9Wlfa813RAEp2bjDSewGp+skLFpH
	 TyJkHYpgzyEe7yDJYn2vWdODCa4bMH/MA4W/BPMwCWAS2cyTWcfiJYrniIxdIhjap/7sz
	 1wR+kouIQsAsy4MjCYCuIjGSiBufJbHjoo1nE6EcXay2IJJ12ywSgTFbNu7rOsnbU42Hw
	 zSG4YNvmEEQI7JJ/3ugzmEyhnbZGhDQXO0LraQ+RjXLDZBEKjnBMB+u2g0IRWeF0WY8bi
	 D18j1GzKd+Q8gzY0/3o5xW5HKKmHCBCP/RgT6CsNZ7PnLapHuZ4LI49sGKclvMnSD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vbmmcp+n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC58606A6BB;
	Thu, 10 Dec 2026 20:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vbmmcp+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44041F0092B;
	Thu, 10 Dec 2026 20:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932992;
	bh=0vtLbLfpM7dTiudTVJtenqsxf88oEkBx76QAe0hSnNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vbmmcp+nhyMMz4X5MktMBgo4FrZlOeHaSyLdWqrV4sV4EEJb9Yls2/wCxk0qw0VqT
	 VJmLmJZtvgXPR9s3ByGtRSQLjG9dN6GF1+fHV8y7RpDVIjaOIZwxMVuI5tPnY1FLeI
	 hEOhCKPUIXx3EznRtETxsuwADHJBkEZJYFUwrDpqrniLPeeRbiMaa7zWMS3H1QDzSC
	 4iVfu+7fgjkvRfJSj3Sbm1MxGMjGqSxfai1qfoSdWKi+cS8Ny7J/hYqPRTeKKd2fcF
	 wihj4YQzpxbhJX2SUK2zdL3Ke+sQXkDqLV2DPY1wAsFUmL8hu3gAXuiUjqXUh4JHuM
	 oyN8W1HPclMwQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Nathan Tempelman <natet@google.com>,
	Peter Gonda <pgonda@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] KVM: SEV: Clear per-CPU ASID->VMCB tracking on VM migration
Date: Thu, 10 Dec 2026 20:03:00 +0000
Message-ID: <20261210200303.769043-3-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200303.769043-1-yosry@kernel.org>
References: <20261210200303.769043-1-yosry@kernel.org>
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

Clear per-CPU VMCB pointers for an ASID in sev_vmcbs[] when the VM is
migrated (via KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM).

SEV tracks last used VMCB per ASID per pCPU in sev_vmcbs[], to flush the
ASID when switching vCPUs from the same VM on the same pCPU (as they all
use the same ASID).  When an SEV VM is destroyed, sev_asid_free() frees
the ASID and clears all the VMCB pointers in sev_vmcbs[] on all pCPUs.

However, when an SEV VM is migrated, the VMCBs of the source VM are
freed when the VM is destroyed, without freeing the ASID. This leaves
dangling pointers to freed VMCBs in sev_vmcbs[]. If the same freed page
is re-allocated as a VMCB for a VM using the same ASID (e.g. if the
destination VM is migrated again), the tracking can miss that the ASID
is now used for a new vCPU, leading to a new VM using stale TLB entries
of an old one.

Refactor clearing sev_vmcbs[] for a specific ASID out of
sev_asid_free(), and call it in sev_migrate_from() to clear all VMCB
references for the VM's ASID.

Note that resetting the tracked VMCB pointers is always safe. It can
cause extra TLB flushes, but never missing a flush.

Since sev_vmcbs[] can now be written/read concurrently from remote CPUs
(e.g. a mirror of the source VM can be running during migration), use
READ_ONCE()/WRITE_ONCE() for accesses.

Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migration")
Cc: stable@vger.kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/sev.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index f91a477fbbbbb..d9f898f7dfdf6 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -320,19 +320,24 @@ static unsigned int sev_get_asid(struct kvm *kvm)
 	return to_kvm_sev_info(kvm)->asid;
 }
 
-static void sev_asid_free(struct kvm_sev_info *sev)
+static void sev_clear_asid_vmcb_tracking(unsigned int asid)
 {
 	struct svm_cpu_data *sd;
 	int cpu;
 
+	for_each_possible_cpu(cpu) {
+		sd = per_cpu_ptr(&svm_data, cpu);
+		WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
+	}
+}
+
+static void sev_asid_free(struct kvm_sev_info *sev)
+{
 	mutex_lock(&sev_bitmap_lock);
 
 	__set_bit(sev->asid, sev_reclaim_asid_bitmap);
 
-	for_each_possible_cpu(cpu) {
-		sd = per_cpu_ptr(&svm_data, cpu);
-		sd->sev_vmcbs[sev->asid] = NULL;
-	}
+	sev_clear_asid_vmcb_tracking(sev->asid);
 
 	mutex_unlock(&sev_bitmap_lock);
 
@@ -2128,6 +2133,8 @@ static void sev_migrate_from(struct kvm *dst_kvm, struct kvm *src_kvm)
 		src_svm->vmcb->control.vmsa_pa = INVALID_PAGE;
 		src_vcpu->arch.guest_state_protected = false;
 	}
+
+	sev_clear_asid_vmcb_tracking(dst->asid);
 }
 
 static int sev_check_source_vcpus(struct kvm *dst, struct kvm *src)
@@ -3634,11 +3641,11 @@ int pre_sev_run(struct vcpu_svm *svm, int cpu)
 	 * 1) when different VMCB for the same ASID is to be run on the same host CPU.
 	 * 2) or this VMCB was executed on different host CPU in previous VMRUNs.
 	 */
-	if (sd->sev_vmcbs[asid] == svm->vmcb &&
+	if (READ_ONCE(sd->sev_vmcbs[asid]) == svm->vmcb &&
 	    svm->vcpu.arch.last_vmentry_cpu == cpu)
 		return 0;
 
-	sd->sev_vmcbs[asid] = svm->vmcb;
+	WRITE_ONCE(sd->sev_vmcbs[asid], svm->vmcb);
 	svm->vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ASID;
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

