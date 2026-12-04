Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366932;
	b=Hi9PlWpuFz6rMnA1DNC2aJz/F69V46toAb01P2ScLEzFYxuvJSusz9F0zVOr2ShAUTt8
	 lH3UVZC/6labsBjWpW8m6mpQWhmLnzLGlIW9A2FnJTCk7BdOEPpeTwoTyc8SFRZQfkQYi
	 EbMHW7pi/lGObkapx20omlFgkulnrErcV+4pR2zktoiXCvLGPpfa1hEPT9FoaTFv+YGJV
	 rACkxx2pVzcDDnGr4Bz0PAWVCw2O0TrELFVR14nootEYKlWmYPW6k57nusZjgIIAxQ3Qz
	 k7h3VPfBCh6yzg5HCQWLxofJny/H8ienZa3yvH7+N3P0IKGaTqgNj3GclIMZRxtnc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366932;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a49JhrQ64WyKC9bUUh/sH59oKQzd71vhV1erMHHGCwE=;
	b=0AuYPh7bk6JS2FdUhGhrDatKBJeZeO9BW+lqkcumiOE54SOo2RY8Jwhn9W2oQL3RTQ3w
	 GvIMEADFXLdfIDtm6bcY1qhtUr45mkZk4v6J+hMxUjK7IfHRn/zNiifGwhtHwg5vweC0e
	 PE1tqs2NcQQcGgP6xkjooL17vcmuAr09iHGimHwfzbwzws8fk6x19rRZrAFnPgFDUb2DR
	 tpUBA47/Iu3mEop4gw/PrbccM1Bap8e72IZ8b+nV0WYB3UepAT4kaUgeBeSzAnvHI02wd
	 u8mgPh4lCqQ8Q62iZg4h8EPXwgpfVLaP+uXk5c0vHk4mlrnuSOOYCxDcnG/tqcG1qZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mcnvcuMM;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1556D606A33C;
	Fri,  4 Dec 2026 06:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1556D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mcnvcuMM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796366933; x=1827902933;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=a49JhrQ64WyKC9bUUh/sH59oKQzd71vhV1erMHHGCwE=;
  b=mcnvcuMMwiD8B7vdwmXgmcBrSGlsdspAwRuqj/TLuo/lk1pimdTiu5PR
   NTHgeG7x2gTOmBMbDphzCHd2c/Bui/f3N2woUuG28QL8+nk6zLwx1Cp21
   kVOqCQp0NTFzOKjVClsPkcphjSXENEBNLn2tRB3KykDTqVqDaR68lX7ep
   Z8+FU5r99vwn5oQm1vHl9FzPgRlYltpPrrHvcUMnOa9tsnju23Y3rnCxK
   PJExI3NBm5tn75VJNBB7GA8puyLyskER2porN22A9XAcCVDDZpyfVYQrx
   lhFnd3o4VU0HuonRGrVmgzqJOb24X8SaSqnC+hjK/fcElvMPO8b001o2D
   w==;
X-CSE-ConnectionGUID: mO3aX8hYQb6PbAswqM1Tcg==
X-CSE-MsgGUID: hIYMoai1RSWuYP7iIdUzCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5353861"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5353861"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:48:50 -0800
X-CSE-ConnectionGUID: IAuB+/uKSl6pon4sQ3cQxg==
X-CSE-MsgGUID: MhevS8rKRpKudfu30FWJAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15659843"
Received: from sohilmeh.sc.intel.com ([172.25.103.65])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 22:48:49 -0800
From: Sohil Mehta <sohil.mehta@intel.com>
To: kvm@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Xin Li <xin@zytor.com>,
	Shivansh Dhiman <shivansh.dhiman@amd.com>,
	David Woodhouse <dwmw@amazon.co.uk>,
	Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	"Chang S . Bae" <chang.seok.bae@intel.com>,
	Zhao Liu <zhao1.liu@intel.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] KVM: VMX: Dump the secondary VM-exit controls in dump_vmcs()
Date: Thu,  3 Dec 2026 22:46:34 -0800
Message-ID: <20261204064634.1569133-4-sohil.mehta@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204064634.1569133-1-sohil.mehta@intel.com>
References: <20261204064634.1569133-1-sohil.mehta@intel.com>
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

From: "Xin Li (Intel)" <xin@zytor.com>

KVM now activates the secondary VM-exit controls whenever hardware
supports them. Print them next to the primary VM-exit controls in the
VMCS dump to help debug failed VM-entries.

While at it, give the entry and exit controls the 0x prefix that the
execution control fields already have.

Signed-off-by: Xin Li (Intel) <xin@zytor.com>
Signed-off-by: Sohil Mehta <sohil.mehta@intel.com>
Reviewed-by: Chang S. Bae <chang.seok.bae@intel.com>
Reviewed-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
---
v3:
 - Pick up Chao's and Binbin's review tags.

v2:
 - Pick up Chang's review tag.
---
 arch/x86/kvm/vmx/vmx.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index 9cc0c37abc44..8498b815fc96 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6502,7 +6502,7 @@ void dump_vmcs(struct kvm_vcpu *vcpu)
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
 	u32 vmentry_ctl, vmexit_ctl;
 	u32 cpu_based_exec_ctrl, pin_based_exec_ctrl, secondary_exec_control;
-	u64 tertiary_exec_control;
+	u64 tertiary_exec_control, secondary_vmexit_ctl;
 	unsigned long cr4;
 	int efer_slot;
 
@@ -6527,6 +6527,11 @@ void dump_vmcs(struct kvm_vcpu *vcpu)
 	else
 		tertiary_exec_control = 0;
 
+	if (cpu_has_secondary_vmexit_ctrls())
+		secondary_vmexit_ctl = vmcs_read64(SECONDARY_VM_EXIT_CONTROLS);
+	else
+		secondary_vmexit_ctl = 0;
+
 	pr_err("VMCS %p, last attempted VM-entry on CPU %d\n",
 	       vmx->loaded_vmcs->vmcs, vcpu->arch.last_vmentry_cpu);
 	pr_err("*** Guest State ***\n");
@@ -6635,8 +6640,10 @@ void dump_vmcs(struct kvm_vcpu *vcpu)
 	pr_err("*** Control State ***\n");
 	pr_err("CPUBased=0x%08x SecondaryExec=0x%08x TertiaryExec=0x%016llx\n",
 	       cpu_based_exec_ctrl, secondary_exec_control, tertiary_exec_control);
-	pr_err("PinBased=0x%08x EntryControls=%08x ExitControls=%08x\n",
-	       pin_based_exec_ctrl, vmentry_ctl, vmexit_ctl);
+	pr_err("PinBased=0x%08x EntryControls=0x%08x\n",
+	       pin_based_exec_ctrl, vmentry_ctl);
+	pr_err("ExitControls=0x%08x SecondaryExitControls=0x%016llx\n",
+	       vmexit_ctl, secondary_vmexit_ctl);
 	pr_err("ExceptionBitmap=%08x PFECmask=%08x PFECmatch=%08x\n",
 	       vmcs_read32(EXCEPTION_BITMAP),
 	       vmcs_read32(PAGE_FAULT_ERROR_CODE_MASK),
-- 
2.43.0

