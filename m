Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522584;
	b=lDCAsQZSFt5UKeB8jRsJ0DAmcsGrKkch43K04LH3XsgNsxRuLK092biIwF4ykhu+P1fR
	 lZI9eXkrAwoIl5WagzG4Ye+AK+C26n6AbXGwgwqvhj33Y+vEvoa75Jg7YZ2w6C1Hmp+5T
	 JlhhQzB24oRSydb+pG2+X4rld2jQ0j98oUzkXkPDEd0Q2Js16V5Mjy48YyP4cmzXYsTbz
	 Y47dGXWENaoUFRiriI+0xp9FKjJ4Gr/va/tOsxReGpwqBiT6nV1afqc7nQT7Hn1j00cGP
	 X4BV64ct9Chs35v3EY9choA0B8+F9jzZ6ebRdDP42iOVjKZzfnd4A/xD4WNyrslNhPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522584;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:X-Change-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YPRQMF2WeJTjXcCZffOtcuFZgSV6nS7EtjuN9cTSsMM=;
	b=NC00ddlkZmYU+dzPQs2dSI9+rExhhCOVbJf/WGlO3vWOjEpVXofZtwoK64ZjnYk8jq7v
	 pCdzrBjPmL4tVrZbw0XshV2+HUKGwGgXE33cCXCk5YwiQ7XHUVCTpTxjr22YDzJ9ymxUF
	 xAgbPbZMmqYzg3oJmNTAaGvtaAZOvQleBLzcHtiE6B8v89cHVTp6mb7RHMGsy99+KmQFU
	 CiNcUT2UnIzOQAUgha5tc7lJDMIi7H3GMe4bAr69RlSqe2RxrvnKuZmzPRCwn07m1lZfE
	 ytEscDnk+cxyaVntrRJrSIxFstIYU6f+/6ac1WlqQsycwjTbcXTjNlVB5X+KeHJgz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=YNJPAVaa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ls1osmkd;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318CE606A337
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 15:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318CE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=YNJPAVaa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ls1osmkd
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 7BE7C1300549
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 10:49:43 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:49:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797522582; x=1797526182; bh=YP
	RQMF2WeJTjXcCZffOtcuFZgSV6nS7EtjuN9cTSsMM=; b=YNJPAVaa0d+wwbkJ0b
	W4v538MJ6LG3OD/FIBgSjys8jo9oIXLfPv20+mWtOSI34Fz0A7TseyS/NuH7gwHF
	45wxsAav5NmPNpjHeDh1wMEbwIc3b+9q7umDYLhSppHRq2MQz7xU5NsBDmvNG2Gn
	bJbkvnhmLMogXuskZo076cXXYCKceFfpkMQvlrvlb/+Y3+dRO5tHYrwWmLb0aKv6
	6BP4O1/OLZU6jsKe+BG/Fy2cCS//J8BN+aIbn8G1BgLD0E0n6J4bmAUs0QwpNa3H
	kH7IFERnHAhet9UI09EiC/GbbntFJfoT/dqD27CDLp1dQ+zCehh/GfltKqBfUvi3
	B+EA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797522582; x=1797526182; bh=YPRQMF2WeJTjXcCZffOtcuFZgSV6
	nS7EtjuN9cTSsMM=; b=Ls1osmkdemM38v62FK+agzeCRgOuhfp0b97eaWqNBLSN
	N2uqrFfVpwnhoerOpy5I8OPVS8ADoa/1+AvKjGr702YzjblWNUo3mAxHUipN8aGL
	c8FPK7hDFcQ830D8aNa0UAXpx2oGKSG+EZpxnkFynhPGmHvjoSxhmFlI0sfrtNQw
	s1nQgvkD7dEmlt92xJb2beTEVMx9GMIVeMljbRs6h1YWCyATBjoMFDnA44zHhWkC
	UVjg7fhhiBVmtHCo9iZDKrQdsjESgOTNqeA3awedqirXRXBJbJ6xG1rHfL+9woHg
	KyvJa2RT8L40vQ0iPi38Zdjee6wsqTOhyiDtOrriGQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797522582; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:P+MzUShKgNElbE7CTd50DG+YFzdvBW1BD6v5Hbz8sKbas/z
	RgQao/9pN5YdMkueCET+swzIc6TjcmZr2AwC8StNAJ474jAQ94H5j4YP402gQTRn
	2S9bfBWUpXx0PDd2LYYFzCbTgcioA5SUi2EkoFFBX5ryaXk5FoVMDK5BicYTMz9w
	m3mvXWrlLxcFCL/AbEPD8z4cXG/PqtKZi6SiAEIsaOcL0epefBymy5m+RgzOpc5+
	eb+RG0+N/GCAZSpsSXFqgcPB+AIrIVazRcP0uaJyn2hbHgsGKckkwu3kGxU0fyrz
	6An/8iOHOUFzGx+aHt6YsaoWBCpGIoD9DPP8L9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:XdPZzUiOXNqMhn+wkK+HySeHFnScrurJBIdVQ6Dl+ZM=:j0gPL6q6hYJJno233IC48vrq7l7hLs68TzQEbJTdC4I=;
X-ME-Sender: <xms:lgQka-o-CaoLQsSZZUDGGf316XcJjNEhEnsUTb-2HRMUMG5DUBBpmg>
    <xme:lgQka3fZvHv1--ATkgDSVqC9_IiiGwhuAL4gdtdqPVxuYVpkopUYEuiSypxJ4jzYy
    fDW9wmHHHkBrTvlmOgRedjngzFIWNs3XAoh3jOXcj7FMAfFTkzw3adPfA>
X-ME-Proxy-Cause: dmFkZTFqUm5mjIrphFE4h2ny8bT3SsWNnIUgqWjCBNh/tzNx6XdyHuIvVYQn6MY0Bvr4ZC
    Vi9kvmbSjeJ0gyMPBRQ38CbRP4Mlz+0DnhLJMTIaCLElB7wfHAqercew5YWonQ2o2TfX/I
    +R8kLbVSMeU/TNX3Uhb3il/dRm8TQAOUj/OIuTPryg7U7sprwzxG8BqTaJBUbbra8lMeDX
    4GV8akklU3pIueeFYUzBUDgy/8deP8s4ZqPo3HnlIY45iv4IxAhX9wB0pbCufJQS/1LdeV
    GQ/ZRE7gXVJjwSjQE8GdGROlJkZSmKLeKkTTzibZPPqIG6/ytP82SsFXnn3Qi9zFZ3ewgP
    lcQKPaTrF55Vy5gBRtHJZYMkscGMsebBEprRdNcNuST87nY5EnW33WJ7CnSRpg7ycRXUOw
    Q+SXXUR8sk0J7cVy8IkEC3KOQpf1vMWK9oggQEsEllOICyP14bBWJIkp1+EOxfU0lAGJKR
    5jWmAt5kQ9ep00gfT5hnKA3Rx7bWGnHgGKLjJ7hSr5c+4wYjTVaFmGm0z1XWVrtn1XS1xy
    ryViEAOx7Ok3//ApWopJhGVUHQWvDDDScKltC6hs/v3G8JJ6NhBPaAWwtJXUOK8/YEciWL
    D0JGIB4b99WpulwWLE6RcBIP4K9oqSNi9RTbryFqOT7kX70cERipNecaawhw
X-ME-Proxy: <xmx:lgQka_3xsN-C48Pn3MIbpiC4__YZz9Q2sxNn-rxFrrJNdf-IMfBDtw>
    <xmx:lgQka3Cw-LYtAK2Q-Rro4xur93p378oDhulVSyf2c4on8aHKphvPag>
    <xmx:lgQka7cH4XMbKEdr0DoaluAmGmv1kpISAxwLfKLmm0bw_uWBjTD1PA>
    <xmx:lgQka07040nB_rGvQ8WarBqlQKgfu-86F3HuUxOomFaC_x0QeRBUTQ>
    <xmx:lgQkaxHy2M8A-8XsBeFtl7MmzBVAO9KzQC2TQmRFxHHAs1kcHZRq5L4e>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 40941B6006E; Thu, 17 Dec 2026 10:49:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To:
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: David Woodhouse <dwmw2@infradead.org>, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86: Keep the master clock off if the host is a VM on kvm-clock
Date: Thu, 17 Dec 2026 15:45:44 +0000
Message-ID: <20261217-b4-kvm-clock-host-v1-1-ea1d2b74fc17@bacik.io>
X-Change-ID: 20261217-b4-kvm-clock-host-8bf502940875
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In a nested virtualization setup, if the outer VM (L1) runs on kvm-clock,
keep the master clock off.  Otherwise its KVM can get into a loop that
interrupts all vCPUs of all inner VMs (L2) at every timer tick.  That makes
the inner VMs slower, no matter which clock they use themselves.

KVM gives a VM a master clock, which is a time base that all its vCPUs
share, but only if the host has a stable TSC.  Here the host is the outer
VM.  KVM has two checks for that, and since ef7d809987c9 changed one of them
they disagree about kvm-clock:

 - When KVM updates the master clock of an inner VM, kvm-clock is good
   enough now, because it reports a TSC value.  So the master clock goes on.
 - At each timer tick of the outer VM, it's not good enough.  So if any
   inner VM has its master clock on, KVM interrupts all running vCPUs of all
   inner VMs for an update that's meant to turn it off.

That update uses the first check, so the master clock stays on, and the
next tick does the same again.  On Intel, with HZ=1000 in the outer VM, an
inner VM with 24 vCPUs got 7 to 9% less work done than with this patch.

It takes one update to start that.  KVM_SET_CLOCK does one when an inner VM
is restored.  An inner VM can also cause one itself, by switching vCPU0 from
the old kvmclock MSR to the new one, and so slow down the others.

Make the first check reject kvm-clock again, like before that commit,
because kvm-clock doesn't guarantee that the TSC is stable.

Fixes: ef7d809987c9 ("KVM: x86: Use kernel timekeeping snapshots for getting kvmclock time since boot")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 arch/x86/kvm/x86.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index d99ba2cb239ea..0b9486606741f 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -1455,7 +1455,12 @@ static bool kvm_snapshot_has_tsc(struct system_time_snapshot *snap,
 		return true;
 	}
 
-	if (snap->hw_csid == CSID_X86_TSC && snap->hw_cycles) {
+	/*
+	 * kvm-clock also reports a TSC value, but doesn't guarantee that the
+	 * TSC is stable.  Reject it to match gtod_is_based_on_tsc().
+	 */
+	if (snap->cs_id != CSID_X86_KVM_CLK &&
+	    snap->hw_csid == CSID_X86_TSC && snap->hw_cycles) {
 		*tsc_timestamp = snap->hw_cycles;
 		return true;
 	}
---
base-commit: d82c92691a1e001ae75083f7d4eb9350d4a8ec27
change-id: 20261217-b4-kvm-clock-host-8bf502940875
