Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940120;
	b=zyf+OrWVmWkftnhHhEpRwCeldEEGc5olJXRAjr6oF8XGHWVstJqs0OnYChtaz0wFMT8j
	 qYlxgGfcJdAwMdm2ALNq4o8UX/UrookA1MqdJQ2OK4O5Jy7DDnH+7M4x7VUuHhdiw5xUl
	 5aqT18hEGIr9wSAeicHRFB08JOZ8uClqHDi3i/fc6vWsZ4iRyk+I7l234rrfE0kevzjA/
	 z0M3pUYhsu6glVe//WfScrEpi/MUzmCydjDpr94smCkTwgYgslURkC6PUBvoJY2aKquyn
	 zXPM1JkgEslYGxq3fBEt+EURT9xJHuYKVGYub4hiuULILE2ns9veZRZKbTtMmgOjtUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940120;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=ZKvrL/jnqDyNwFH/0SypjsFx1MwadzK4dOEc+1OwuB0=;
	b=IInvDe2goy0oXW7eKutZQ8w3yQhMv92GWKuiiI3N5T/WNuREBOB4V0X9p+MbQELDB2Bz
	 W9Kp4j+Z2O7ewpBz9N8uR3SayPVmd9rQGdkeFE9WPZ9C7Ndex0ni335esyd1QtET/YOpN
	 1afqlrgb1S3wRc/tezHPflSOIWwKZBQJU+Zi1Lv0bAD+sZlWdEcrhVIaYv7V61O/h6+fD
	 Hpmqp0wpcYMzqB8QzlCbvfoAHNpycFTu591/P7UtKWtSlRS4VmIysU1Mx0GS8tTgTymnb
	 tDAew0M+FGv1f9fx4HrkzAzYEC4CEbQuzJYkki99N0I1FthYpMW3S0aW7Ck3UeDxDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=jFhg33Iz;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0B7606A687;
	Tue, 22 Dec 2026 11:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0B7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=jFhg33Iz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=ZKvrL/jnqDyNwFH/0SypjsFx1MwadzK4dOEc+1OwuB0=; b=jFhg33Iz7FDDDZ21IB4j09/SwU
	Q6iiUIEgpmb/Nnp8GMVso7yPS9fSHWyumN43vo4ro74m68UiRPrVBgslVsBI3Wj0WiX139b0p0d3f
	Angl5aua4RdWv7a1NoUYVHHYwrgzrPo6p3uUp5rkcXATP8tdxjlYZ9rTVjTKs7M4sISW9EPN/WVVs
	HzfQai3Q4sjliQa0VI6E/3Rm26pZ3rSniwCQNrD6f7I6LNXEOLpbbZj3BnVTEIc1P84umscss9sJK
	76/T00kmx41an4ESDoaMFS2ZsBcvfS3xzuMRDAW1ud9J0bBUYwgh08vbwqCLnG9y82iLxpwE3188X
	/ZJtxvHw==;
Received: from mailer.gwdg.de ([134.76.10.26]:50652)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfyM6-008kCd-2E;
	Tue, 22 Dec 2026 12:48:34 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfyM6-00000000Oqm-2gzM;
	Tue, 22 Dec 2026 12:48:34 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:48:28 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <mlevitsk@redhat.com>,
	<santosh.shukla@amd.com>, <yosry@kernel.org>, <jmattson@google.com>,
	<amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>
Subject: [PATCH v2 1/2] KVM: x86: Re-evaluate pending NMIs when entering SMM
Date: Tue, 22 Dec 2026 12:48:16 +0100
Message-ID: <20261222114817.2449710-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
References: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-GWD-05.um.gwdg.de (10.108.142.58) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

KVM allows two NMIs to be pending while NMIs aren't blocked.  With vNMI,
one of them sits in V_NMI_PENDING and the other in
vcpu->arch.nmi_pending.  If an SMI is pending at the same time it gets
injected first, and enter_smm() blocks NMIs while both are still
pending.  On the next pass KVM can't move the software NMI into
V_NMI_PENDING, so it requests an NMI window with NMIs blocked and hits
the WARN in svm_enable_nmi_window().  After RSM the guest takes both
NMIs, even though only one can stay pending while NMIs are blocked.

A guest can get there with an SMI IPI and two NMI IPIs to a halted vCPU,
and userspace with KVM_NMI and KVM_SMI.

process_nmi() already limits pending NMIs to what the blocking state
allows, including a pending vNMI.  Call it right after SMM entry.  Don't
raise KVM_REQ_NMI instead: the request would stay pending if KVM_RUN
returned to userspace before the next VM-Enter, and a stale KVM_REQ_NMI
keeps vcpu_block() from blocking.

Fixes: fa4c027a7956 ("KVM: x86: Add support for SVM's Virtual NMI")
Cc: stable@vger.kernel.org
Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 arch/x86/kvm/x86.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8633f92d4d64..b7fe767263d7 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -7768,6 +7768,15 @@ static int kvm_check_and_inject_events(struct kvm_vcpu *vcpu,
 			vcpu->arch.smi_pending = false;
 			++vcpu->arch.smi_count;
 			enter_smm(vcpu);
+
+			/*
+			 * SMM entry blocks NMIs.  KVM allows two NMIs to be
+			 * pending while NMIs are unblocked, e.g. one in hardware
+			 * via vNMI and one in software, so trim them to what the
+			 * new blocking state allows; otherwise KVM would request
+			 * an NMI window with NMIs blocked.
+			 */
+			process_nmi(vcpu);
 			can_inject = false;
 		} else
 			kvm_x86_call(enable_smi_window)(vcpu);
-- 
2.34.1

