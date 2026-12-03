Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280854;
	b=ipaBDKssG/YyoFwPBoEjMMoxHDyYK1z8ZSwHb3f0xA7RdMxzZvTWtx/2ahimX0EYY9OL
	 kynv8WBruOg0Dp4ymOX6MuYP6FhWU1MTRvvKS5VXl39rxhsisHhwgTSpuF67OfOi7Ldvt
	 9she850A5pIJk4CV+d39+zv0ic4YpFoN1GX+UYig3TxmSzfoKfQTmGU0uCPXtcN56jfrt
	 qdp92ujLG+lttxdQ0TTSTQiDS55VGiLH9Kgw/om0RAzuuSGKpc8wIxi9fBQF0r6SUmgW+
	 CaiH9rc2ACuBvxEY+afc3W06I4WJjBg9CGSwXzFiJR6EOMX1c6cpZW5WpvnYVwh2tuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SOjWbIk/opdjVQ5fx4EfOv6Zisof/uCvK60rpdcrCGY=;
	b=Zw2JfXjP7/sY010nvCQMlsjFfojKMm+SMnsWgwvCyuBkLzfRKytpaNmtbz31InSmcPK7
	 MJykk3sNh0hqE+rLSAhFVA6gLHusdBfzPHCk/kPyV/2gXrMkxTIwHLU0kZEBiPEx1abih
	 KIvGotCkIy2vzKm2J/TJVzy+d5nfpD4X/y+CPXKyb7HEOfJC6jWeX462wG7uGFXVjy3qi
	 v83+PkCchrqZS3506gMKZI9+yk/gn4YShUyFzExSQ08QFgKlj7XG7ZFdT21WYNkxb5TD1
	 /UcljJ0SHX4LJTEJHEssBZuEKu9Gcqldx1OyoTMvBNGRZHaVmoWOimiT4+uuABGsMAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ifFMp/em";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1905A606A33A;
	Thu,  3 Dec 2026 06:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1905A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ifFMp/em
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796280854; x=1827816854;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SOjWbIk/opdjVQ5fx4EfOv6Zisof/uCvK60rpdcrCGY=;
  b=ifFMp/emvb3cigjGxJrSQo5EFHReA12QJzUOz+O6qn6yntU5po+XYX5C
   tdAz6NxIVNs4v6LdhEwc7jfAGAVyBul7uKLBr4jPJgZCQ3HrivJQhwfj5
   OfidXeIDYXy+IJ4Rnoow2/S8DIHocp2gu7OY7TQlw57990zbcFpYG5M7I
   Eg3xzlQxkv5oaz3lo8W65Xkkf6CRjAIAtjybYTe1RdvysHXfK8F7BcUCw
   2gB/VElLrQxu5aln6vJLtoI0c1wVX52vO2jkvcaO3eUL8gQObjdOrBkdD
   ASFoThsX9faV1LE8Xj5g0xjSWEzX9BsO+EAHKNTx/8ZmD5HwSz5IiXzam
   A==;
X-CSE-ConnectionGUID: Pw3KOmnVQK6bBVMuyi7qgw==
X-CSE-MsgGUID: 5FHiIG6MSbCT7a0Iv86eFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5223584"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5223584"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:54:12 -0800
X-CSE-ConnectionGUID: 5u1atWbIS9KfH+tfug/mkA==
X-CSE-MsgGUID: rJdYO9g9SIyluYK28y04qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14056233"
Received: from sohilmeh.sc.intel.com ([172.25.103.65])
  by fmviesa006.fm.intel.com with ESMTP; 02 Dec 2026 22:54:12 -0800
From: Sohil Mehta <sohil.mehta@intel.com>
To: kvm@vger.kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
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
	Sohil Mehta <sohil.mehta@intel.com>,
	"Chang S . Bae" <chang.seok.bae@intel.com>,
	Zhao Liu <zhao1.liu@intel.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] KVM: VMX: Dump the secondary VM-exit controls in dump_vmcs()
Date: Wed,  2 Dec 2026 22:51:49 -0800
Message-ID: <20261203065149.2952509-4-sohil.mehta@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203065149.2952509-1-sohil.mehta@intel.com>
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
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
---
v2:
 - Pick up Chang's review tag.

v1:
 - New patch, split out of FRED KVM v10 series so that the dump covers
   the field this series adds.
---
 arch/x86/kvm/vmx/vmx.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index 1387d400fded..7899ec885084 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6499,7 +6499,7 @@ void dump_vmcs(struct kvm_vcpu *vcpu)
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
 	u32 vmentry_ctl, vmexit_ctl;
 	u32 cpu_based_exec_ctrl, pin_based_exec_ctrl, secondary_exec_control;
-	u64 tertiary_exec_control;
+	u64 tertiary_exec_control, secondary_vmexit_ctl;
 	unsigned long cr4;
 	int efer_slot;
 
@@ -6524,6 +6524,11 @@ void dump_vmcs(struct kvm_vcpu *vcpu)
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
@@ -6632,8 +6637,10 @@ void dump_vmcs(struct kvm_vcpu *vcpu)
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

