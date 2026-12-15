Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353988;
	b=FTtNGgjRS1GSCRL8F5fgjwTMeT0dCswT4gsKMdNxgOUUl4zPc4ditU8XKmFfOWQSm9hE
	 z/HH7VMt1ok+KC/OYz/jJ0nXE5c9rdFb1DWGG/1r9S66p31+OrTh9Gi8fWqBjmNSODgB4
	 /XTav2q12+xYHxDLHiBdHVlvExeqBG98MQVFobsUIMeFbfpTvA9MEwuYbxBHNrqR74wAg
	 2jIqSJBsJ2DeHsjf9kmauTrPm4yyUUtKBGr3SM6RqgLm9NoywG/F4s0sw9q4eJuezgLyb
	 izt5xfZNg+wknyuRQUH3q55lQDyjCdYXIEwfhWnxIllR6FqVUepT464QAiHdRnhjIOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
	b=yTMYUM9+SoxjOQ7JFV4NWJyQjiclznm9Bb4LlASWTmur2c2y6rCxOE45G0pH88I8dRIP
	 kvCOZYJ6rOffsyZcT2JzcjEx1hiFgxKIUzNkEBcmOxUc6VLDvx1bS+Th0xm435XIxV6R3
	 nXaOdKH6iJQ/Xoo3/HCh1bUNKaWXVDWUi9EDjFVb2rheleKH3I/BzC+hNjs6sSOzpScSg
	 ghvvd3V5mZOQeudYhj2vVF0bli5LjL+eoRZTfueq7ZDiatxpm+rooVCiDtP2sXhjDiKrU
	 UwJbHpyEoU9Qk9lnq7znINPyeanCLB3OBOVla1IYuteiZj0O7Sm/kzwYLkF+TnZm7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJ4YMbt+;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323D0606A31F
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJ4YMbt+
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389abda70cbso1588557eec.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 08:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353987; x=1797958787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
        b=eJ4YMbt+yZD7aI7HjFXHHK/QZUo+Nfay/cor1iU+Bwr/mZoH2XXfjOQtSpRe78Ovr/
         gVGp+8UfOtqkJHXRmEFdwWLQmqXllssuam1sqHBzwhRWlJNSvqAh3V0RxEbHBCymdskd
         7j05r5yC5mezSh5t6wiEXNUZeKHiwtJZay7UreZaIy1aFEORHr90t54/j+iX3QVYZAgI
         DcM2vXuqVXxOUP2v1a1WV+LOXKF6TovLuKIZhAsc7wMWvc0BbJIm6GHYZvZLs0aBs7c3
         EoYpChFDPf62OGl6hOQGL0ZhyapCWBc1WroY2htMrdwDW2p5bCB8PHtAd7tUhoMf0ere
         gNXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353987; x=1797958787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
        b=GMQLj0Y2YCFp23N1urS74ywuxgeK4D41YXlsdSW0pn+kL4x2pz53WEIXK8F4G5Tfl1
         w+zGw7czBAJ0R8+qkTuuk2fhpdB3dnHHVnSTWu05tGHRzWkIWiothwu7Yl3QtejeCRPj
         UNqobrvbTCXICEcoWo30pl9khD20aSR2is92xnpEmJ442sMdFkLO296qPXTIyEfQsg4V
         0FTYmUsIM6QBKY/4JE0OHHzd7CWb43yA4PPPgxVlw9BRmH0xql6c15i/YTinEjP1+CKo
         h7LfnznftVRKLD8i6tidRxhRlEKjn+n3XMl7kR7k3/mqs5+8GehlGubpqJuTE5aSPCs9
         RXdw==
X-Forwarded-Encrypted: i=1; AL+hErGzq40sys58oYaOZItsvwn4mfktoijAxlGx5L5YaBL3/inCWTAJrmKA58lc/ZJYtLVKeAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBWcjqfNFVqZoO6g7bvAmrcUqibJahbnTdXTyfKzXZHLHTlkD4
	BBf6Oujlnv73r3OMc8z6jf1RYqzT7Cr9jazKSy8O07zn0ox3C47+eLiK
X-Gm-Gg: AZFdTZf4jyER/iyh4vnxzFHP1wlnOtEsZAvYAlo+FL0uoDVPMI7YZ1uCW/Jl+ryslva
	124M4hYGyLrWvbiDvTm+bKPMNxlTlv/QlEYoKYD01TSifYD3oXUu6GIXPC02k3OUyfin9Lvotfh
	DgXx4P9fq8S6PD5rtf6tKwM78X4ejsQKnem53H18ujGq+BAGZgEVusUkomY/+3gLcNOeVbkzbDP
	iZOFsR41G2RXsASC4FjX+t5UWW/9lCz33vKd2q/UDOQ+Bm9dikWA8yC22h53fLqGXt4Ui8qlqTE
	xcj1hqsbi+MoGl2NAC80Bj6BVQylZyRiHpVVOEngziiMQyJDiNRdf2nyY/Jymq7X5SIReuGpyQ8
	BrcN1rAj96vTVSbKpFlWrShv13tzfQy0t2dhGqtCUl/zfo/7Dh/HIfTyzfPTtz7Ga3n4oAKQXNN
	WFMyquk5rzchj1Q9np7h4vnwTGI/mbO9ujMSohpMVNWW/0Y+OxcMIe6Xdtumdsd/0YINcqn10u4
	k4sFPADLZ8IUsvywMwlbbp1fXNLHfCFjvh483mNaEL+fcTcIs55p5wIJ+IAIdsu4uB+HVyCK37f
	fHSZopnIX4NCf1pFgsG+mNR62RaIlsedewjWaM/AA2IEWTZo00xT2Jxj1NBcN8RAbN9ym1fIN58
	8DYDO5UIN8+yhtQb8mn65Pq8=
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr3312736eec.6.1797353986181;
        Tue, 15 Dec 2026 08:59:46 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm6028412eec.1.2026.12.15.08.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:59:45 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Alexander Graf <agraf@suse.de>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	co+4b8e7267f77ad4b4@bugs.sh,
	stable@vger.kernel.org
Subject: [PATCH] KVM: PPC: Book3S PR: Fix off-by-one SLB index bounds checks
Date: Tue, 15 Dec 2026 08:57:32 -0800
Message-ID: <20261215165729.2509040-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

kvmppc_core_vcpu_create_pr() sets vcpu->arch.slb_nr to 64 while
vcpu->arch.slb[] has 64 entries, but kvmppc_mmu_book3s_64_slbmte(),
kvmppc_mmu_book3s_64_slbmfee(), and kvmppc_mmu_book3s_64_slbmfev() check
slb_nr with '>' instead of '>='.

With slb_nr == 64, vcpu->arch.slb[64] indexes one element past slb[],
overlapping slb_max, slb_nr, and the start of vcpu->arch.mmu in struct
kvm_vcpu_arch. A supervisor-mode guest executing slbmfee or slbmfev with
RB = 64 reads the host mmu.slbmfee or mmu.slbmfev function pointer into
a guest GPR, while guest slbmte or KVM_SET_SREGS with index 64
overwrites those fields.

Reject slb_nr >= vcpu->arch.slb_nr in all three helpers.

This change was developed with assistance from an LLM.

Fixes: e71b2a39afff ("Add book3s_64 guest MMU")
Reported-by: <co+4b8e7267f77ad4b4@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Cc: stable@vger.kernel.org
---
 arch/powerpc/kvm/book3s_64_mmu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kvm/book3s_64_mmu.c b/arch/powerpc/kvm/book3s_64_mmu.c
index 61290282fd9e..b897064a0cb4 100644
--- a/arch/powerpc/kvm/book3s_64_mmu.c
+++ b/arch/powerpc/kvm/book3s_64_mmu.c
@@ -372,7 +372,7 @@ static void kvmppc_mmu_book3s_64_slbmte(struct kvm_vcpu *vcpu, u64 rs, u64 rb)
 	esid_1t = GET_ESID_1T(rb);
 	slb_nr = rb & 0xfff;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return;
 
 	slbe = &vcpu->arch.slb[slb_nr];
@@ -426,7 +426,7 @@ static u64 kvmppc_mmu_book3s_64_slbmfee(struct kvm_vcpu *vcpu, u64 slb_nr)
 {
 	struct kvmppc_slb *slbe;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return 0;
 
 	slbe = &vcpu->arch.slb[slb_nr];
@@ -438,7 +438,7 @@ static u64 kvmppc_mmu_book3s_64_slbmfev(struct kvm_vcpu *vcpu, u64 slb_nr)
 {
 	struct kvmppc_slb *slbe;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return 0;
 
 	slbe = &vcpu->arch.slb[slb_nr];

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

