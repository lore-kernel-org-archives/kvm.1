Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639778;
	b=i31kRw1o9/235gR/YpCX4wmCH+0ZWqoAFpdDq4QNEzI8X3YwW15HGZe6lklc2gVdHN76
	 s8M8jLyQkHXMpnOp5IocDZ1APIGjvHWQz5yoroqj+67B7OotASX9Ulie/5bUdP9IvL7Hp
	 1UVDQZqpyvclUShwkaa/YrT/ZulMP1mMmV1hJGXpCYqrLNYWznmsUaG559CYe0UlvJZlW
	 bGZttwoROOJvhGpiFB9wBJiub1PZGAD8fSSxl1LakPE0LBkCQHO+M7ZT6UEleyJqeu9gL
	 ZlptqezeexIHIkgtvdsp9Q/zNM8b9/98NRacmHNsBaiG+slgBs0dRDgTf6LU0Qd3l4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639778;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WDMsaFAnk3JC3Q3kjlH/SqC5RzcEXA/BsTUev8DtIDA=;
	b=kmn+nNOTFyp53ASV4R5bJmm0kmPV2nPF3nfJAvORcWL3ZtdBflNoA2vLtDoQtePplLgw
	 uD609ci+uUnWD0lSvVED3RkYKwIfhX40atm2q/6udOcQ9potm6ZznOqvMXWc1VPsjhand
	 Mt8yvYzciGOp7dPsYE0rThVPx9u1SRefWto+p1jTN/PTONnbSjlUGbMqEsrX8VZyjfAZY
	 EASI+kUCDV0KvPtDiXsVjCLsIVJ64uivNVaRJckOFr4BrPlVocyOBwQwMVfbUK4ekD7eY
	 aUC3sU+nrlfn3BbPYlI30Jbu5x7B/DFhfhYkzt5exDV5uLTxvq8QxR28ocWdHleKzfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ZIzZ0pyj;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CE5606A335
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 14:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CE5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ZIzZ0pyj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798639775; x=1798898975;
	bh=WDMsaFAnk3JC3Q3kjlH/SqC5RzcEXA/BsTUev8DtIDA=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ZIzZ0pyj1T+ewxlhHzxtGrSCJ6KU8Ca0rozUYUFm7oEnpNuUSnh2Agi8I2EgFgX9x
	 iYP4KqxXsVyMGS2a+uBr6Epv9UU6Lbl97j94V82hFATKK1PfyS1vSU97Ko1RRtQDEh
	 HY1cNrcHpCyiS2F+5DpkcOoVCFuEjGGSyZIhRL4JNf7SjBUQiNxMmGMbTAe/zx5qyW
	 tCkuxq3PWKtCLIIOGoWUsOQeimd5K39smIWqD8Ewjta2OL96MzuEOMqC1W66tzQ/X5
	 pMQd3k+t6OYWjQYeBC/+KIAk0OkSo8j3F7tNmnOYZIYvjvLJCk9HfxtzzuKIlALSn8
	 SQNbXFgkc4ITQ==
Date: Wed, 30 Dec 2026 14:09:28 +0000
To: "seanjc@google.com" <seanjc@google.com>, "pbonzini@redhat.com" <pbonzini@redhat.com>
From: Yuma Kurogome <yuma.kurogome@proton.me>
Cc: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] KVM: x86/mmu: Read parent SPTE under tdp_mmu_pages_lock in NX recovery
Message-ID: <5D4knzm_P1TDAci8fMV8iNl67s_e7GHODF7zUfcpZCrqE_8lFKVNeMbir8Dky_444i8sNJJrSxnO-OkMxdA69b1sjz6dmkX15Z6DuJB0hw4=@proton.me>
Feedback-ID: 204489101:user:proton
X-Pm-Message-ID: 8b597fe7529d64424ca519791217adccc83b1c07
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

When recovering a TDP MMU NX huge page, read the parent SPTE before the
shadow page is taken off the list of possible NX huge pages, i.e. while
holding tdp_mmu_pages_lock, instead of after dropping the lock.

A task that zaps the parent SPTE of a shadow page on the list then takes
tdp_mmu_pages_lock to remove the shadow page from the list, all in the
RCU critical section in which it reached the parent page table. If the
parent is itself on the list, the recovery worker can zap the parent in
between, at which point the child is still on the list. If the worker
then reschedules, and thus starts a new RCU critical section, that
section doesn't protect the parent, and reading the child's sp->ptep is
a use-after-free.

While a shadow page is on the list, its parent can't have been freed. If
the parent SPTE still points at the shadow page, the parent hasn't been
handed to call_rcu() yet, i.e. the worker's RCU critical section also
keeps it alive for the subsequent CMPXCHG. If the parent SPTE was
zapped, the zapping task is still in the RCU critical section in which
it reached the parent.

A parent page table can be on the list only if the host maps the memory
with a 1GiB page.

  BUG: KASAN: use-after-free in kvm_tdp_mmu_zap_possible_nx_huge_page+0xf0/=
0x290
  Read of size 8 at addr ffff888103545000 by task kvm-nx-lpage-re/81
  Call Trace:
   kvm_tdp_mmu_zap_possible_nx_huge_page+0xf0/0x290
   kvm_recover_nx_huge_pages+0x765/0xa30
   kvm_nx_huge_page_recovery_worker+0xe6/0x140
   vhost_task_fn+0x161/0x330

The splat was obtained with added delays to widen the race.

Fixes: a57750909580 ("KVM: x86/mmu: Recover TDP MMU NX huge pages using MMU=
 read lock")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yuma Kurogome <yuma.kurogome@proton.me>
---
 arch/x86/kvm/mmu/mmu.c     | 19 ++++++++++++++++++-
 arch/x86/kvm/mmu/tdp_mmu.c | 13 +++++++++++--
 arch/x86/kvm/mmu/tdp_mmu.h |  3 ++-
 3 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 9a5c13e..3e32640 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -20,6 +20,7 @@
 #include "ioapic.h"
 #include "mmu.h"
 #include "mmu_internal.h"
+#include "tdp_iter.h"
 #include "tdp_mmu.h"
 #include "x86.h"
 #include "regs.h"
@@ -8120,6 +8121,7 @@ static void kvm_recover_nx_huge_pages(struct kvm *kvm=
,
 =09struct list_head *nx_huge_pages;
 =09struct kvm_mmu_page *sp;
 =09LIST_HEAD(invalid_list);
+=09u64 parent_spte =3D 0;
 =09bool flush =3D false;
 =09int rcu_idx;
=20
@@ -8161,6 +8163,20 @@ static void kvm_recover_nx_huge_pages(struct kvm *kv=
m,
 =09=09WARN_ON_ONCE(!sp->nx_huge_page_disallowed);
 =09=09WARN_ON_ONCE(!sp->role.direct);
=20
+=09=09/*
+=09=09 * Read the parent SPTE before dropping tdp_mmu_pages_lock, as
+=09=09 * the parent page table can't be freed while the SP is on the
+=09=09 * list.  If a different task zapped the parent SPTE, that task
+=09=09 * must take the lock to remove the SP from the list before it
+=09=09 * exits the RCU critical section in which it reached the parent
+=09=09 * page table.  Once the lock is dropped, sp->ptep can be used if
+=09=09 * and only if the SPTE pointed at the SP, in which case the
+=09=09 * parent page table hasn't been handed to call_rcu() yet and is
+=09=09 * protected by this task's RCU critical section.
+=09=09 */
+=09=09if (is_tdp_mmu)
+=09=09=09parent_spte =3D sp->ptep ? kvm_tdp_mmu_read_spte(sp->ptep) : 0;
+
 =09=09unaccount_nx_huge_page(kvm, sp, mmu_type);
=20
 =09=09if (is_tdp_mmu)
@@ -8175,7 +8191,8 @@ static void kvm_recover_nx_huge_pages(struct kvm *kvm=
,
 =09=09=09 */
 =09=09if (is_tdp_mmu)
-=09=09=09flush |=3D kvm_tdp_mmu_zap_possible_nx_huge_page(kvm, sp);
+=09=09=09flush |=3D kvm_tdp_mmu_zap_possible_nx_huge_page(kvm, sp,
+=09=09=09=09=09=09=09=09       parent_spte);
 =09=09else
 =09=09=09kvm_mmu_prepare_zap_page(kvm, sp, &invalid_list);
=20

diff --git a/arch/x86/kvm/mmu/tdp_mmu.c b/arch/x86/kvm/mmu/tdp_mmu.c
index 97c9d3e..d7938c2 100644
--- a/arch/x86/kvm/mmu/tdp_mmu.c
+++ b/arch/x86/kvm/mmu/tdp_mmu.c
@@ -866,11 +866,17 @@ static void tdp_mmu_zap_root(struct kvm *kvm, struct =
kvm_mmu_page *root,
 =09rcu_read_unlock();
 }
=20
+/*
+ * @parent_spte must have been read from @sp->ptep while holding
+ * tdp_mmu_pages_lock, with @sp still on the list of possible NX huge page=
s, and
+ * in the current RCU critical section.  See kvm_recover_nx_huge_pages().
+ */
 bool kvm_tdp_mmu_zap_possible_nx_huge_page(struct kvm *kvm,
-=09=09=09=09=09   struct kvm_mmu_page *sp)
+=09=09=09=09=09   struct kvm_mmu_page *sp,
+=09=09=09=09=09   u64 parent_spte)
 {
 =09struct tdp_iter iter =3D {
-=09=09.old_spte =3D sp->ptep ? kvm_tdp_mmu_read_spte(sp->ptep) : 0,
+=09=09.old_spte =3D parent_spte,
 =09=09.sptep =3D sp->ptep,
 =09=09.level =3D sp->role.level + 1,
 =09=09.gfn =3D sp->gfn,
@@ -896,6 +902,9 @@ bool kvm_tdp_mmu_zap_possible_nx_huge_page(struct kvm *=
kvm,
 =09 * sufficient, e.g. the SPTE could be replaced by a leaf SPTE, or even
 =09 * another SP. Note, spte_to_child_pt() also checks that the SPTE is
 =09 * shadow-present, i.e. guards against zapping a frozen SPTE.
+=09 *
+=09 * Do not dereference sp->ptep before this check.  If the SPTE doesn't
+=09 * point at the SP, the parent page table may already have been freed.
 =09 */
 =09if ((tdp_ptep_t)sp->spt !=3D spte_to_child_pt(iter.old_spte, iter.level=
))
 =09=09return false;
diff --git a/arch/x86/kvm/mmu/tdp_mmu.h b/arch/x86/kvm/mmu/tdp_mmu.h
index bd62977..2ae481f 100644
--- a/arch/x86/kvm/mmu/tdp_mmu.h
+++ b/arch/x86/kvm/mmu/tdp_mmu.h
@@ -65,7 +65,8 @@ static inline struct kvm_mmu_page *tdp_mmu_get_root(struc=
t kvm_vcpu *vcpu,
=20
 bool kvm_tdp_mmu_zap_leafs(struct kvm *kvm, gfn_t start, gfn_t end, bool f=
lush);
 bool kvm_tdp_mmu_zap_possible_nx_huge_page(struct kvm *kvm,
-=09=09=09=09=09   struct kvm_mmu_page *sp);
+=09=09=09=09=09   struct kvm_mmu_page *sp,
+=09=09=09=09=09   u64 parent_spte);
 void kvm_tdp_mmu_zap_all(struct kvm *kvm);
 void kvm_tdp_mmu_invalidate_roots(struct kvm *kvm,
 =09=09=09=09  enum kvm_tdp_mmu_root_types root_types);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
--=20
2.52.0.windows.1
