Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940121;
	b=z73+8JWMokRq1xtr3NwtD8Hfcb7+0dMelq1zKjb4fDNPPCU+cucbMfJQueGpbBa4S+Ue
	 uwTRXfF0veFuhmrSxHKbFLjoinELE2kIPU+Dy8aTSkKrUVX9/oeSgKmPYtoB0jCFE4N5s
	 roZlgEGN9p2g9srPgEuRAHp+zReQ7yh/85CJForZbFjUVM+G1Pe8Wj5aH/xupz4t3uGSW
	 AlFrRTbZrHhCXyez+u3/lFQz8aMPRwqf9GBTuPlKqlbMZyVDLd62zT9PX2mEnl4W5jPLg
	 mCyahgrHsRpC+nFI5S2XCVZtEzpGEaD3Vr3PH9XyExYcqciApkpREuvT60xCOefErsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940121;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=MCvD0wUe5+rKknoUGhhS+AhogPS62MbtLzMmMT3rnfA=;
	b=gL8NYR+88Q/fmPL50bZJO/Rbu5a44H2bMz5r1afkc2YDWbg3lefFNNSmI0T96zTKyyW3
	 oRBeRV+JM8xoW559Ljmd+rc4LkW1FI/3PKthqomWpWdMtN4/h3sfAL1wNKKwGgXrtBTjh
	 CAc0VATxmW8fXa2jxxencPaXsYXW54yDZE2FOilUq14BxRK/33na1i3fs7hdZn5d8AFmk
	 PcfexGQ4YUBD0yUJm/2Do4jRKKNLLSM6MdPxeBxH+WkfGgRYKM7Ny8XqQje+b9tx3m1Xt
	 1w6daN0kuRnYoIt+661KnAVDt9un1yTBBO9HM5EqLZ3rSe/EUzQv1fWeZ2BubpS+3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Jswl99HW;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05B2606A689;
	Tue, 22 Dec 2026 11:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05B2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Jswl99HW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=MCvD0wUe5+rKknoUGhhS+AhogPS62MbtLzMmMT3rnfA=; b=Jswl99HWy6m+iPi6U0DPcBfz/R
	+UHHmTQ/rJbznWR8ppICE2Ag4d8+vZsAz2la6VSBMNvYtvOeEBWV0hIPol9+5Rl7uaRhtrAtp9VDo
	XMtNF9Ikpm/cC4AS7tZAegoyHPU+N12/h6wj+441m3fN9X3+j3WZaWfjdPYBi5xG1mEf5txIwWKOG
	CP/e62CRWPJ6x9RoDZJ/u3o7y/kd2GOKRA3GMwGMx0uIriSt3W554xH7cIgtJ89lM8C5nJM6CQQRA
	ye5pzwfQTSqd5rUad2zTrSCjkr/JXDHbvgtLswaFQDLvwGGBfhqVnS3yje5fqik7+5Kxk/l/t0Cqy
	2os5oBOg==;
Received: from mailer.gwdg.de ([134.76.10.26]:54592)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfyM6-008kCc-29;
	Tue, 22 Dec 2026 12:48:34 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfyM6-00000000Oqm-2Xfh;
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
Subject: [PATCH v2 0/2] KVM: x86: Guest-triggerable WARN in svm_enable_nmi_window() via SMI + two NMIs
Date: Tue, 22 Dec 2026 12:48:15 +0100
Message-ID: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-GWD-05.um.gwdg.de (10.108.142.58) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

XXX RETEST v2 BEFORE SENDING (selftest and the three variants on the AMD box, selftest on Intel); then delete this line XXX

Hi,

A guest can hit the vNMI WARN in svm_enable_nmi_window(), the one that
b4bd55646747 ("KVM: SVM: WARN on vNMI + NMI window iff NMIs are outright
masked") kept for the case where NMIs are fully masked.  Any host
with vNMI is affected (Zen 4 and newer, kvm_amd.vnmi=1 is the default).

It needs an SMI and two NMIs pending at the same time.  process_nmi()
puts one NMI into V_NMI_PENDING and keeps the other in
vcpu->arch.nmi_pending, since NMIs aren't blocked yet.  The SMI wins, and
enter_smm() blocks NMIs (V_NMI_BLOCKING) while V_NMI_PENDING is still
set.  On the next iteration KVM can't hand the second NMI to hardware,
so it asks for an NMI window with NMIs blocked, and the WARN fires.
process_nmi() would drop the extra NMI in that state, but nothing raises
KVM_REQ_NMI on SMM entry, so it doesn't get to run.  After RSM the guest
takes both NMIs.

On a Ryzen 5 PRO 8500GE with v7.3.9 and default kvm/kvm_amd parameters I
can trigger it every time in three ways.  The first works from a guest
kernel with no nesting at all: vCPU1 does cli; hlt, and vCPU0 sends it
two NMI IPIs and an SMI IPI.  The in-kernel LAPIC delivers SMI IPIs, so
the guest only needs SMM and two vCPUs.  The second uses a single vCPU
with SVM: clgi, a self SMI IPI, two self NMI IPIs, then stgi or vmrun.
The third comes from userspace: KVM_NMI twice, KVM_SMI, then KVM_RUN.
Every time, the state at SMM entry was nmi_pending=1 with
V_NMI_PENDING=1.  QEMU turns SMM on by default when KVM supports it and
q35 uses the in-kernel irqchip, but I haven't actually tried it under
QEMU.

Without vNMI it's the same sequence, just without the WARN.  On Intel the
guest also takes two NMIs after RSM, although only one should stay
pending while SMM blocks NMIs.

Patch 1 calls process_nmi() right after enter_smm(), so pending NMIs are
trimmed to what the new blocking state allows.  Patch 2 is a selftest
built on the userspace sequence.  It fails without patch 1 (the guest
takes two NMIs) and passes with it, on the AMD box and on an i7-1355U,
and on the AMD box it also hits the WARN without the fix.  With patch 1,
none of the variants above WARN anymore.  The series is against
kvm-x86/next 692aec42b449 and applies to mainline too.

v2:
 - Call process_nmi() right after enter_smm() instead of raising
   KVM_REQ_NMI in enter_smm(): the request could outlive SMM entry if
   KVM_RUN returns to userspace first, and a stale KVM_REQ_NMI keeps
   vcpu_block() from blocking (review of v1).

v1: https://lore.kernel.org/all/20261222110633.2410650-1-amirmohammad.eftekhar@cispa.de/

Thanks,
Amirmohammad


Amirmohammad Eftekhar (2):
  KVM: x86: Re-evaluate pending NMIs when entering SMM
  KVM: selftests: Add a test for NMIs pending across SMM entry

 arch/x86/kvm/x86.c                            |  9 +++
 tools/testing/selftests/kvm/Makefile.kvm      |  1 +
 .../selftests/kvm/x86/smm_nmi_pending_test.c  | 72 +++++++++++++++++++
 3 files changed, 82 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/smm_nmi_pending_test.c


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.34.1

