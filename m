Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722177;
	b=gi0hSqMLPhLZ7WbQMZG14tcKi1EIveXeW7Tg6asLMouM+gATn57m7DOc+2XsS+9tyfmM
	 LokGLIwuFXne9Nwaf5WOH6iiv4Hbc/ya8DVcs3zKi+juaKSZESceNo05i7eMx4eN50drg
	 SoJzuThB00rooZhwoL3SV5Wcc3DD+Spm30Y4wwdz9TMJxehwP8jhliC488Wh6jpOHsgQt
	 eg6dIyT6NU4A0UHY2tEqvVHX3zPJXpeHbaLIWiy0TFHnD3ucR6babvInAtJdkVqGi8Vi6
	 Sza+3XQtG9IZx6TUtusSFC3/7AqxCB0h0Elr0HskkMYQCsPa9qC1aLeCLD3+S+yW1OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722177;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=ppykGXRxRXqtAYCXGGikiVLiSPHg6sAuEk6laRqX078=;
	b=BmFlCmI+YL5V4DDYAhHsJmvZEeKl8xtbpQC2zBpS24f/ICixwnxLsyhnlxOQjcZzNpud
	 LGn0gH8+KZef5Ch4dJ6LhMLTze8s6GR5eLd2Hpy48+5ZCiykCpSo/IfIrBko9eTc3qUWr
	 tkmCYD1Gnnz9eL67xP5GO+lBcU/j+/xFzB0So/aE9grqLTcpz4L+AbVEaMFPExBGY9MuX
	 HVSO2LidiUnK4mWbs8wjDMaoYyIXzOW1t5/5y57HRspQeTOPOCg3bg4DcvcK3KdHpJu9e
	 D56nwbOCAxKlxUUeMZHhK06EvIX4f0CMAX3dmb7spOuoYDbOBaQgljesAmQLegNeSXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Y7p5IXDi;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3A1606A332;
	Sat, 19 Dec 2026 23:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3A1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Y7p5IXDi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=ppykGXRxRXqtAYCXGGikiVLiSPHg6sAuEk6laRqX078=; b=Y7p5IXDiT3WNRwkN3KN1DGCjkl
	CpKvTR6cQDCpXI/Dx2+C9Bh4AoPTnEbkKM5U/N+nqMJxoGl9DGpzosf2UPr64UErloeRxjl1kSD8O
	B8PHbQp7n3ww9CpTmBuzqYofDGhYtZENLi0BNP0h4fQ6uRIaH2GaaCq3832z8bhIRCnPRMyVOK873
	bKPBz9kINzQZ6vEipt6AwR6oDTA+JCQmLVj65tgywH13oyCrazuZ3/u+ImnBd6RSZe78lh1IrQbTm
	xie8NXh7Wqg64Zi7X0DvSxEGF8BSo9GA5lx1dQ4a3Pak4jWzYRDaNBCdEzNZc3iWtsONy/A/oHXku
	UMhhDVHw==;
Received: from mailer.gwdg.de ([134.76.10.26]:42522)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3et-007cz2-3C;
	Sun, 20 Dec 2026 00:16:11 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3et-00000000MB0-3ue6;
	Sun, 20 Dec 2026 00:16:11 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sun, 20 Dec
 2026 00:16:05 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH v2 0/2] KVM: nVMX: Missing VM-Entry checks for the HLT activity state
Date: Sun, 20 Dec 2026 00:15:52 +0100
Message-ID: <20261219231554.307810-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: MBX19-GWD-04.um.gwdg.de (10.108.142.57) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

The SDM has two checks on guest non-register state for the HLT activity
state that nested_check_guest_non_reg_state() doesn't do.  HLT requires
SS.DPL=0, and the only events that can be injected into HLT are external
interrupts, NMIs, #DB, #MC and the pending MTF VM-Exit.  KVM accepts
both entries, while hardware fails them as invalid guest state.

This goes on top of my v3 "KVM: nVMX: Add the activity-state
cross-checks VM-entry requires", which adds the STI/MOV-SS and
wait-for-SIPI checks to the same function.

v2:
 - Do the HLT checks only when a nested run is pending.  v1 broke
   restoring a vCPU that halted in L2 after an injected event: vmcs12
   then holds HLT next to the already delivered event, and
   KVM_SET_NESTED_STATE failed with -EINVAL (Sashiko).
 - Selftest: run every case by default, each in a fresh VM, with TAP
   output; add a case for the restore above; fail the NMI case if L2
   stays halted or runs its own code instead of the NMI handler; check
   KVM_RUN errors; use a repeating timer instead of a one-shot alarm;
   report guest asserts; use the existing constants (Sashiko).

Tested on v7.3.9 on an i7-1355U, with v3 applied.  Without patch 1 the
two forbidden entries are accepted.  With v1, the entry cases pass but
the restore case fails (KVM_SET_NESTED_STATE: -EINVAL), 3/3.  With v2
all four cases pass, 3/3.  The restore case also covers v3's STI/MOV-SS
check, as L2 halts with STI; HLT.  vmx_invalid_nested_guest_state,
nested_set_state_test, state_test, vmx_preemption_timer_test,
nested_exceptions_test and smm_test pass, and the kvm-unit-tests vmx
results don't change.

v1: https://lore.kernel.org/all/20261219154622.4082832-1-amirmohammad.eftekhar@cispa.de

Thanks,
Amirmohammad

Amirmohammad Eftekhar (2):
  KVM: nVMX: Check SS.DPL and the injected event on nested VM-Entry into
    HLT
  KVM: selftests: Test nested VM-Entry checks on the HLT activity state

 arch/x86/kvm/vmx/nested.c                     |  35 ++-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/vmx_nested_hlt_entry_test.c       | 213 ++++++++++++++++++
 3 files changed, 247 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
prerequisite-patch-id: 95e800bebf9b6af28ac2c384cfb2f080467a2571
prerequisite-patch-id: f2d28e0795bef3dd852a0a3895e70f2ab30e8b56
-- 
2.34.1

