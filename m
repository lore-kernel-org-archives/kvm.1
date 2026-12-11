Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011894;
	b=yXYD8GYfVUHnzMZFUMTpPuP5pCyFvCN1cjAom6SQ3VXAkZVMwgMQyfuPO3MqJFb1/Dct
	 68lL7y7n0rJOIqsrBFICby0LTZNq1wbpecqLXgrLsy2xzHZ4oZPR2PNO9ZHrcQMq9vIK6
	 WEMEkx7KZ4RU+/qEPr/5u8y7ppVoQc2ZjbTXCCImBbH+ex/aYdXkRGAy+Ie6BMxWKzrzC
	 q+67ZbqExUTrigZFnUAXJ1Kp3l2p+0fHRxtYI/3DrFoKEQiWpxzXhe/giNDnRfKMnh9gp
	 1SOJNm6f3rCdCqhskHvItZFyb4OQ73+GHgYAyvjPU4/SeyBkLdxNgetzI4s+DD9EIDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011894;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=XZLQb9fJQ22/pViLu6cYQaOhD2QOsxAQS6MafoIr6y4=;
	b=NPx3vq+97QN63toT/jN6o+kmCdD2ZmpgYoMDx1wMx5HQ2b8p1jrRSnvsIntqCttleVlv
	 uk5LzunyhCEIqs/DgqQS0WOF+eqQT3CoA9BAApLuiTRmFr7MMCicSjsbR2RKGWNW/cIu3
	 P5I5/0DyDsc7vGp6FO2fe+BZ2d8jW+TZAppeR0vqQ3UK8O2k6G3BbC1RxksNLBMU31bmC
	 W9HxKE1mk478Mt5LkRS8pc3zsivs4VGOlx/gv9rnE7HeJXv7pi4lJWhDB3nvC2C0xsX/d
	 G2fjZcFGlC6osfV2gJyoR5NcesT3lt82h3/GEYHgrXE4DQWQTSo7YTIbpAmpv+IzEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=W18nzHFV;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44391606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44391606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=W18nzHFV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1797011879; x=1797271079;
	bh=XZLQb9fJQ22/pViLu6cYQaOhD2QOsxAQS6MafoIr6y4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=W18nzHFV3Cd9eCMx2QcWqugOSQWaxVm6G9laydYkz9gaEkhHTl5qQJhAbpLhAqzCe
	 SJK1bGb1d9ubk5D4Ugi3raF9TvZNq4V4GbIMWP1VGW7yHhW5Gb8DO0MbDLGxp7d42c
	 8oywmbUBnTDcw5viLbvNARHxmDDIVOfJmptkA6fXCSVHAuRS+njmtj68ZxCs3mS6qi
	 7VVTIo5kFKGiABVV6veGHbPjp0vx8PzNZ6UAkRzh1zAtbzQz5pC9dKOkrE0oL065G7
	 Z3qOaK/TImw7N73z2dvZVbDYMBaOWvPOhYgOwAkB780tPQqj3yuLqN0IZBK6KwvRS5
	 ZzToqbr8B3UIg==
X-Pm-Submission-Id: 4jmHNY0XJfz1DDLj
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: Maxim Levitsky <mlevitsk@redhat.com>
Cc: kvm@vger.kernel.org,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: [PATCH v5 0/5] KVM: nVMX: fix nested APICv emulation for windows guests
Date: Fri, 11 Dec 2026 18:57:40 +0100
Message-ID: <20261211175740.154-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261125155819.408795-1-mlevitsk@redhat.com>
References: <20261125155819.408795-1-mlevitsk@redhat.com>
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
Content-Transfer-Encoding: 8bit

Hi Maxim,

This series makes a stall go away that Panayotis reported for Windows
11 with VBS/HVCI, MBEC and hv-evmcs off:

https://lore.kernel.org/kvm/227b820546d234e33aa49d40a6a5b293@panayotis.com/

Setup: i7-13700K, kvm-x86/next cbe54fc3462b plus my nested SSS series,
Windows 11 26200 with VBS and HVCI, hv-evmcs off, 15 minutes of CPU and
disk load per run.  Windows reports APIC virtualization as available in
that configuration, and without your series the guest stalls for up to
250-300 seconds; kvm-x86/next alone does too (with CET off).  With
patch 1 alone it still stalls.  With all five patches it ran without
stalls in 2 of 2 runs.

kvm-x86/next no longer has load_eoi_exitmap_pending in
leave_guest_mode() (70ab7673336b), and its leave_guest_mode() sets
vcpu->arch.mmu first, so I applied patches 2, 3 and 5 by hand there and
patch 4 by hand in free_nested().  The lines added and removed are the
same as yours, except that in patch 5 old_value is declared separately:

 static inline int leave_guest_mode(struct kvm_vcpu *vcpu)
 {
+	int old_value;
+
 	vcpu->arch.mmu = &vcpu->arch.root_mmu;

-	atomic_set(&vcpu->arch.nested_guest_state, 0);
+	old_value = atomic_xchg(&vcpu->arch.nested_guest_state, 0);
 	vcpu->stat.guest_mode = 0;
+	return old_value;
 }

Tested-by: Dennis Reußwig <dennis@reusswig.codes>

Thanks,
Dennis
