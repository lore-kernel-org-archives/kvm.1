Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534713;
	b=AYsncr8Z0PDtODVG87IeMCPLJk9sDd8X0JtiXS05FoTmA6HUosDf2N9cTKypOd3EIzRP
	 TE7yEMkIrgJHYE0spoy+ZrSPLfEnKw6ToPR9gaCtFK+7EU2a6PIZLhcscB0ce5q5qFjkS
	 lPnnzluQVCoayX+8/TKwZTuHf+MCx1TWq6aBG97MhAeGL4m8C0Q905Vf2Mk5sbNFCDFC0
	 eKsQhN2oPJlc1c7PkcueEAhTlSbIlDXF8I5NzN0lsGXRza4PBt6Rp8IePAEGWLYdetSj7
	 q8sTfKjhcmKCgnXg8uHeom7m4WBNihOkGz9Z2GUEckQr7ANqs3Wd+G1ekiHgoYnJflw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534713;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KmEPRBSAOLpt5j/F1y+f3TFMGSvRj7wj5hko/QnO/CU=;
	b=iVupda8Hb/rVBL7Mr9cZcJ2GLv0qI8PMNRXZmA534+OCM5n8/C8muSoFOTUPKwJsVF6r
	 cdERDp7KXp5vyV7LDDezPrE2EgdXGT4ImR79g8ck/zsfiyTBtvdc4bt2/i/5BBs7myX3L
	 kmfZ4+g4sCaR25Gvm6xqK/YrtFN9KEChH8PswHQ76rHsX8bXn6trQ7htCB6p6Tv6gP5Uf
	 4FMdnu5sTxXkeFI6xznYTHp9fuDdvU6Z3OvpddbMKiuMSF8WRQqCmq6Fnao+w/JmIRuQ5
	 G75wz3oWjpoxM7MKpYtZ9rfdIkLMtXzgzHiT/QFoezJbR6zq8Kxe7f+xhHt/jirwyVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcfCELm+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002CA606A31D;
	Thu, 17 Dec 2026 19:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcfCELm+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797534712;
	b=UKy2QYKUThUbz+UEOFUl5vo7vXs3jgx8FYzOGSgB3CMjCXtfvjo6RPsJxMASzrbxp4wa
	 n9V8z2Y8WkqbUzFJnmYr9vLYMzgl7NbWWfPqAvj5mySN3/GjSIgPObyCxWNneQo//vraw
	 ASzpV4u6f99s+Y31bMdWzcfrTqh6cAbjvUSiTV6Erq0FQTHsh3mnWw+UyPkEFy0i9+67f
	 +fUHvCDwQR1hh1ykpsDcXgVZoUKTLAIaWk12hlV2BVvP2HVhzFA+UhIKxa61aWEXEkBAz
	 nXBt+K8F5yPujYGNOVEx2q8CjhCPDlGz5i6x1XNBsRBk2R1zJYH586aWH03rzEXfamA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797534712;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KmEPRBSAOLpt5j/F1y+f3TFMGSvRj7wj5hko/QnO/CU=;
	b=AS6wcXkjn7R6ac459i+j+AUERJ7uQYakPAw7ZCzpn0r8BLE9LMbcu93kd8GCLmhX+O89
	 x/r9X00r4Thkib8aHUsDHQRLb03UawYIylPJvKs7M0QDGZOulb9Sbd4J3KkZy8rTk9sJx
	 GjaTCzTUWQsQMVgrgnW05npBm1BT22QKrZBZPVEm3YTzu04wRA+AVJYJ3gWiGbH38h0cz
	 SjaUN5B7jIW1c1hjX6iokgWMQLADtYuKfNrngM1Oojzharfbb2zxB6nDLz969vQuxqxLf
	 7XOxJnnPS4W5ayKKPFA2aJNSeBrf1VYtDv/swYxDN+fB0yamsKE2d3Zbe9vTR4AYBSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F231E1F000D9;
	Thu, 17 Dec 2026 19:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534712;
	bh=KmEPRBSAOLpt5j/F1y+f3TFMGSvRj7wj5hko/QnO/CU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DcfCELm+69eOldkyidfbS2AfAnn2d/Ca1R1zv/CKO9Gr4rq9QpLyBSGoCkgbINNlY
	 Lg3aljWHUTkYrES5ZB4LFhR8PnqZfN4V8tN43FyZXEjqaWwZWh7reE69MCjeUO9DPH
	 zgRafws7vHoGlXe9WB40qLSW10fDCdPJ0KbhWAahE3wB4kbmWN9A5Xb5poti5/mi0y
	 2rowFVnPHgKHr5kFVHg+IoK8hLiP8gI7Pb8GT3ChVfkdmdTXwxKwK6u+b4fvjiBcpq
	 GSBmfiawJo0QGKS/ohkR2VhjDugWdulvOtJP8L9XlgYrfdITctjINCXgy/Xm0Na6vK
	 WvmZ7kHCG3Rcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 82E404121C;
	Thu, 17 Dec 2026 19:11:51 +0000 (UTC)
From: Shanay Soni via B4 Relay <devnull+shanaysoni12.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:41:50 +0530
Subject: [PATCH] KVM: x86/mmu: Don't prefetch gPTEs that would create RWX=0
 shadow EPT SPTEs
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-c1-rwx0-prefetch-v1-1-b52fdaeda8c5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMSwqAMAxF0a1IxgZswe9WxEEbo8aBSusPxL1bd
 Xh4vHuBZyfsoYoucLyLl3kKUHEENJipZ5Q2GHSiM6VVjqTQHWeCi+OOVxqwSEvLZGyhO4Jwewc
 5v2Td/PabHZnWtwP3/QC6JbL1dAAAAA==
X-Change-ID: 20261217-c1-rwx0-prefetch-859becab82fc
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Shanay Soni <shanaysoni12@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797534710; l=5896;
 i=shanaysoni12@gmail.com; s=c1; h=from:subject:message-id;
 bh=UaB/DQjlNQE/canrhZBhPW8V0QvcDmR6j2tmTgKCD28=;
 b=six7iZazi10bB/BaMO6MBNESDMtK+sr4LU/LLPqswOqAUZoEPF0jofflDp2FpLzjkIIHiNNzd
 STDpXGzM0dhCSrxvES7pspWed5CTYCOSkj7zU1mQz9RaEAXDPgMZ0Ut
X-Developer-Key: i=shanaysoni12@gmail.com; a=ed25519;
 pk=3ccslJHpkAdg6/c0khdrXK85wNoFZZZABl+Rs9srw8o=
X-Endpoint-Received: by B4 Relay for shanaysoni12@gmail.com/c1 with
 auth_id=1915
X-Original-From: Shanay Soni <shanaysoni12@gmail.com>
Reply-To: shanaysoni12@gmail.com
Content-Transfer-Encoding: 7bit

From: Shanay Soni <shanaysoni12@gmail.com>

When shadowing L1's EPT tables, FNAME(prefetch_gpte) computes the SPTE's
protections as sp->role.access & gpte_access(gpte), i.e. it combines the
protections of the parent (non-leaf) entries with those of the prefetched
leaf.  With EPT execute-only support, that combination can be RWX=0, e.g.
if a non-leaf entry is read-only and the neighbouring leaf entry being
prefetched is execute-only.  FNAME(prefetch_invalid_gpte) accepts such a
gPTE (it's present in isolation and has no reserved bits set), so KVM
creates an SPTE that is shadow-present from KVM's perspective but not
present from the CPU's perspective, and make_spte() complains:

  WARNING: arch/x86/kvm/mmu/spte.c:199 at make_spte+0x64d/0x730 [kvm], CPU#0: qemu-system-x86/89
  Call Trace:
   <TASK>
   mmu_set_spte+0x284/0x7e0 [kvm]
   kvm_mmu_prefetch_sptes+0x13a/0x1c0 [kvm]
   ept_pte_prefetch+0x1a4/0x270 [kvm]
   ept_fetch+0x800/0x920 [kvm]
   ept_page_fault+0x388/0x3b0 [kvm]
   kvm_mmu_do_page_fault+0x1d2/0x370 [kvm]
   kvm_mmu_page_fault+0xda/0x570 [kvm]
   vt_handle_exit+0x11/0x80 [kvm_intel]
   vcpu_enter_guest.constprop.0+0xc33/0x1c80 [kvm]
   vcpu_run+0x76/0x450 [kvm]
   kvm_arch_vcpu_ioctl_run+0x759/0xbb0 [kvm]
   kvm_vcpu_ioctl+0x466/0xa30 [kvm]

Commit 9fb3565743d5 ("KVM: x86/mmu: Drop RWX=0 SPTEs during
ept_sync_page()") taught the sync path to drop such SPTEs and added the
WARN to catch KVM creating them elsewhere, but the prefetch path can still
create them.  L1 can trigger it at will: map a page through a read-only
non-leaf EPT entry whose page table also holds execute-only leaf entries,
and have L2 read the readable page; the resulting fault prefetches the
execute-only neighbours.

Skip prefetching gPTEs whose combined protections are RWX=0, mirroring
FNAME(sync_spte).  As noted in 9fb3565743d5, a RWX=0 SPTE isn't
functionally harmful (the guest translation really is inaccessible, and
KVM reflects the resulting EPT violations to L1), but a guest-triggerable
WARN is a bug, and is fatal to the host with panic_on_warn=1.

Fixes: d95c55687e11 ("kvm: mmu: track read permission explicitly for shadow EPT page tables")
Cc: stable@vger.kernel.org
Signed-off-by: Shanay Soni <shanaysoni12@gmail.com>
---
Reproducer (kvm-unit-tests x86/vmx_tests.c, v2 test).  It needs EPT
execute-only support, MAXPHYADDR >= 40, and EPT A/D bits disabled in the
EPTP, as setup_ept(false) does; with A/D enabled the neighbours would also
need the Accessed bit to be prefetched:

  static u8 rx_data[8][4096] __attribute__((aligned(4096)));
  static u64 rx_pdpt[512] __attribute__((aligned(4096)));
  static u64 rx_pd[512] __attribute__((aligned(4096)));
  static u64 rx_pt[512] __attribute__((aligned(4096)));
  static volatile u64 rx_gva, rx_val;

  static void rx_guest(void)
  {
          rx_val = *(volatile u64 *)rx_gva;
          asm volatile("vmcall" : : "a"(0ul) : "memory");
  }

  static void ept_rwx0_prefetch_test(void)
  {
          char *va;
          int i;

          if (setup_ept(false))
                  test_skip("EPT not supported");
          if (!(ept_vpid.val & EPT_CAP_EXEC_ONLY))
                  test_skip("exec-only EPT not supported");

          *(u64 *)rx_data[0] = 0x1122334455667788ul;
          rx_pt[0] = virt_to_phys(rx_data[0]) |
                     (EPT_MEM_TYPE_WB << EPT_MEM_TYPE_SHIFT) | EPT_RA;
          for (i = 1; i < 8; i++)         /* execute-only neighbours */
                  rx_pt[i] = virt_to_phys(rx_data[i]) |
                             (EPT_MEM_TYPE_WB << EPT_MEM_TYPE_SHIFT) | EPT_EA;
          rx_pd[0] = virt_to_phys(rx_pt) | EPT_RA;        /* read-only non-leaf */
          rx_pdpt[0] = virt_to_phys(rx_pd) | EPT_RA | EPT_WA | EPT_EA;
          pml4[1] = virt_to_phys(rx_pdpt) | EPT_RA | EPT_WA | EPT_EA;
          invept(INVEPT_GLOBAL, 0);

          va = alloc_vpages(1);
          install_page(current_page_table(), 1ul << 39, va);
          rx_gva = (u64)(unsigned long)va;

          test_set_guest(rx_guest);
          enter_guest();
          report(vmcs_read(EXI_REASON) == VMX_VMCALL &&
                 rx_val == 0x1122334455667788ul,
                 "L2 read through read-only non-leaf EPT entry");
          skip_exit_vmcall();
          enter_guest();
  }

Reproduced on v7.4-rc7 (db76e4b3b62) and v6.18.54 with nested VMX: L0 is a
KASAN kernel running under Bochs' VMX emulation (no Intel hardware at hand),
L1 is kvm-unit-tests.  With this patch the reproducer no longer WARNs, L2's
read through the read-only entry still succeeds, and the kvm-unit-tests
ept_access* tests give the same results as without it.
---
 arch/x86/kvm/mmu/paging_tmpl.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 939a10fc111..794d5b38668 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -592,6 +592,16 @@ FNAME(prefetch_gpte)(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp,
 	pte_access = sp->role.access & FNAME(gpte_access)(gpte);
 	FNAME(protect_clean_gpte)(vcpu->arch.mmu->w, &pte_access, gpte);
 
+	/*
+	 * Don't prefetch the gPTE if the combined protections yield RWX=0, e.g.
+	 * an execute-only EPT leaf under a read-only non-leaf entry.  With EPT
+	 * execute-only support, such an SPTE would be shadow-present but not
+	 * present from the CPU's perspective.  FNAME(sync_spte) drops SPTEs for
+	 * the same reason; treat the gPTE like any other unusable gPTE.
+	 */
+	if ((pte_access | shadow_present_mask) == SHADOW_NONPRESENT_VALUE)
+		return false;
+
 	return kvm_mmu_prefetch_sptes(vcpu, gfn, spte, 1, pte_access);
 }
 

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-c1-rwx0-prefetch-859becab82fc

Best regards,
--  
Shanay Soni <shanaysoni12@gmail.com>


