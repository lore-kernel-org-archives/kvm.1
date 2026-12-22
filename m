Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937612;
	b=NPwSes4sJYmZXuJH1F/AjL9SMbaIJv8Urt+KJp8qy9MRxOTUzZCifAQ3yeUmpStd7WXw
	 10kFipisE8KywW/3C/TgqkttflAmpdEfjIm5L+dlMGykFELZmYVY0askeMx2A/QoYH8o/
	 2BwHVOeQ3EmZ9k3eTm4aMCCHkvvjRTtyI1OkiAABV1V0eB/KB3lB9UeyRC787faN+tHPy
	 kQqbXDVPxM8V1jTz7sdtIPnpHA3BO9HlnAtapBvTdEnqJHWJAglpV0WLlJxRZI96gk7Kh
	 nc4EP3eci+1KwJIL+UG3mshrjQZz8UqUTvDyZ2c7LfwvyFjypWd2GYFBlJ4+S5m+TRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937612;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=gGzwqg6T6hQy4YjRQm9pr5K8WBGu9zO1ECyC2hOOvYI=;
	b=VcxcARWri9hAbMgJZuKzSdWa7fcPTLq14q65ZFkKe5H7N4XI2xsJEsHl1stmn0oS/Csg
	 1RW4p3sJrJqpQlvu4/ZbWHXd+dqza125pPvbMRuw3RZtA5vpzJJfHTVnnlmPdwXNw9rqy
	 YjSyGQ1farcOuktyScrOtUgTy/3sVNBq3OUf4eGxD1KEWm1kEl9nkGfb0518lvvykHhPE
	 hH+anIOC9Q4AFBB94WxFUimh2RKOwCiYdVAUVwtEaISqOC5OvAKS56vuxZhZu4GV8YrOQ
	 hhPnSTVXiggnRWhZK5o1+OqhWItRcif6Oi/p+32OJClpNHoSmnl0NOjauWHXobZsZFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=UOVujc2F;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E215E606A31A;
	Tue, 22 Dec 2026 11:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E215E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=UOVujc2F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=gGzwqg6T6hQy4YjRQm9pr5K8WBGu9zO1ECyC2hOOvYI=; b=UOVujc2F0bN5y0FJzBnwZYnYJj
	lGcn92KhifbBcUfeC7+aUWGRBmNpMV9ii9iGBSm5Eu0UDSemyPGKoQ/GDffC/afrkJqtvq512x3kb
	0ButSP0EdhogDU6URQWRDBwxT/DsnNbGMMYHsNs4w2dW5/jA3E+4l/6qPj5op3dE8qcwN8lxayVkV
	KcWc/rOrqqzeczhRfqGJrakEv21+N0Xuxzbbh6DL0IoTUxwCBHYECModFIrlIlIlfETp7WWYE2Xk5
	rXw/6ZOY8BJuKwSJLV5nJKSJk9RZDCo3QGkMM28054Yt6lX+Ycp83MarcuuliQ2+F1gBxdViQdRB9
	IPS1XrpA==;
Received: from mailer.gwdg.de ([134.76.10.26]:42523)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfxhd-008j0H-0s;
	Tue, 22 Dec 2026 12:06:45 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfxhd-00000000B6s-0jKz;
	Tue, 22 Dec 2026 12:06:45 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:06:44 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <mlevitsk@redhat.com>,
	<santosh.shukla@amd.com>, <yosry@kernel.org>, <jmattson@google.com>,
	<amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>
Subject: [PATCH 0/2] KVM: x86: Guest-triggerable WARN in svm_enable_nmi_window() via SMI + two NMIs
Date: Tue, 22 Dec 2026 12:06:31 +0100
Message-ID: <20261222110633.2410650-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: mbx19-gwd-02.um.gwdg.de (10.108.142.51) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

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

Patch 1 makes enter_smm() raise KVM_REQ_NMI after blocking NMIs, so
process_nmi() gets to re-evaluate what's pending.  Patch 2 is a selftest
built on the userspace sequence.  It fails without patch 1 (the guest
takes two NMIs) and passes with it, on the AMD box and on an i7-1355U,
and on the AMD box it also hits the WARN without the fix.  With patch 1,
none of the variants above WARN anymore.  The series is against
kvm-x86/next 692aec42b449 and applies to mainline too.

I sent this to security@kernel.org first, and Sean asked me to post it
here.

Thanks,
Amirmohammad
