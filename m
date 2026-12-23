Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023883;
	b=FSSNHQKVf3gKibNzLECS5cTUyeUK7ueY/7xf4xDY7CRDwraCemQ3pa1RBkGZd4FmHvMO
	 Mp35I9Ys2W2L89du5te7IsYC+qCBPm8GqlauFZBHFJIB8d499mwqZdApzuxEV9NFCtlJx
	 xI0evkyj9MDhXFwbWRfFx6SIOLDFXteDV1yPvD1KyC3OSlRVzmr7PZMD8/Ie60RM52C4m
	 CMZvwp5jHFLbLGErX93HDTe19Oceko67bBZo0MR+UVaXnVcBksj2fGBUJSZtvBQ1tEgnR
	 v7CcBMo7FBUpny7/yEah9h9Xzi+ANp92Ns6ah/fvoocg1EOpbUWgX2mny0lhI0w+mBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S8osarkBuIdcKslydwQA0EK1rKSvvAGoWDnNesbEsOg=;
	b=fKr8IZuxTsi1t/3S/z7Ygq8Vf0CY4rN9usp91zpBVgdFnIyqhlIfkNkA7nrEjxJ7ajUv
	 oO0fq5VW8N2qNlOe+TiO54TL1au1PQJ0s20pO0AHPG4xUL3MuhJS21C5eQLAF9HXvI2aM
	 +sRZA9Lh+hWrCDhiESge5dDPgAYu1mQg0Uf7jqtXiyK42KbND4Ib83/4FIMxJsKuiTSWo
	 WR/XVrIIVmAMHU3LM+k6CW2NdX+sTaS+wuESGZupr+mxJxh0L6T3dzwXKWyC3bJ5XKAGm
	 +mhN0M6uMpfYPeMmbAi0ti0GYQHFZOw1jTJB5e0G7oBqcfaG3dfoXEPiuIGn1M8AY8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xnpomgy0;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E91606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 11:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xnpomgy0
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bb70a29d57so1309124a91.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798023883; x=1798628683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8osarkBuIdcKslydwQA0EK1rKSvvAGoWDnNesbEsOg=;
        b=Xnpomgy0q5iJv6Xlht4O66KKUIv7XB7lFIgC5wo/2gNrn4xMIS07yWbREAu7a1n1LE
         yg5qpCLIPm1Zr5dApPst69N1DSrW9aOiYcMG5/InK63Gx/91asukU7s2+1wrU2Qo3P9R
         xyDdC0lEg2q7B9Ba8uvSeH+e7rmS20K+r7Zx2jASaaV+z0rqnHxCoBt2GwEXDGev7Jzk
         AYIBHOJjJbYoF4eq2W1wnc1aB63iG0LoJqAYFc2KLHRYq1DGK/ziYXeNTXus2178HxxW
         zjY6d3WVOvS72qMNmlm/hZt5nWeDhb97v8f9NC9GcmxHd3czxoKXrFNWQMaorPggFfsA
         2hmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023883; x=1798628683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8osarkBuIdcKslydwQA0EK1rKSvvAGoWDnNesbEsOg=;
        b=UYar/isC8yIl3s5NI2aHtM/iIbdrqCvKDWK1K3sX/IZpu68xgrsbDKXwSnMP7cHAa+
         kQK3M/NzmIJUpx+LTG5Gu+XAz+6abB94VzoMlM1GG/wEd82MDgKNMbIXG8qNJhu3Hu+e
         8ZoFQ0mARM6GkpyO1DRNvJWvqBTgfBH7Iju1eDoivrCCgLPT5cFQNBkAsOnO9DgF+7vt
         G+81Fg28ziB8jL7EJnLf44g87NlsVlXGx/NTy8rYPsc2Ip+5L5GqPx+pDAkoOgrIOKMm
         uoUJkvL0tHDwFI6T52VTS4e3gb9c91e72Dyq3yhYtGSJWOs2Uo10L3WFf5MOzjk14Gp7
         BJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErHzvpRjVe/Oo6f4O8Hk6WMTMkmaTp60EVXJnfR8LbALaFoYvksYoJDj7VwnD0YKRfgKeWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOX6TIITTyfmw+8bm/VWSQzi9hk9M1cANEX8LOE+YUb/c+8Hty
	zu95HtJ6zviWHQr34MzaHCjVmIhdObPwJocYnIhBry42UTVUoArj27mo
X-Gm-Gg: AZFdTZf8CiCOWLwNOGUNFnqVbNAk4HGm234xljXnWyUFFCDN4R2BPw7rvxuwHFAJMFV
	Iqv1nzKa+2Swpm0sP97stbsey5frN7OTp+mhoJ0aigfnCcAOPP7tsUWCfmiwxeOqGJ2KPnZqGkD
	8gOco+lklOAfl91VmcXI5c6kWre42X4spUy7Bl1wR3q6D4xDsYT72tYjqOFjvz5iAT6RB0GToX0
	SH6DAuRt9NhseeSS9M1i9xpiGl46yfxbYpuGMnQtepI+jrZc6m9JhoLO6v8/87exXUqd9hsNYTN
	hXSSJoB5gkZD1dNeG2bBcFPqCSkki0ARrpul7CZOO8npABvU0nS4woaK8S3IPTcX6/GsxBlg4vg
	zSqCvxIc4GQOs9ohrY/Bntw2y/+lIodu2hIgwEm0pCZHGTpKp59eLVKnKKKQzDcPaqw+7OQXcpW
	KZc97wCbjc4FDxb1+pp/+/WCRKcbQJWChej4MfEIOwChNvT+0pF9aWm3TmBTwUDeP4c2pPG28rU
	GPfq402NH6lLLdBX71HqdAvTJws+NglGy66tlxrdozt25gb7Ly/xbP2Sq1B6/iyBFWtU+ECHWQT
	yOfGun9UOa6GijqvmvxfLXhEO7ptzFPScDmcKfpwX6NGEK2AAmLGkhmmIFMRw8N20KhWAE3VlRC
	ZpuOtRLYOMk89u6Cwiiw3zIwRO1uYOHicT4Y9ajENtJY7RlpTSQ==
X-Received: by 2002:a17:90a:c10f:b0:3bb:f26d:4b56 with SMTP id 98e67ed59e1d1-3bbf26d4c06mr788078a91.13.1798023882679;
        Wed, 23 Dec 2026 03:04:42 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm23013789a91.3.2026.12.23.03.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:04:41 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] KVM: selftests: Test non-canonical values of IA32_S_CET and IA32_U_CET
Date: Wed, 23 Dec 2026 11:04:37 +0000
Message-ID: <20261223110437.2170318-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayuZOp9fQuaMTl97@intel.com>
References: <ayuZOp9fQuaMTl97@intel.com>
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

On Wed, Dec 23, 2026 at 05:49:46PM +0800, Chao Gao wrote:
> With the alignment check dropped from kvm_is_valid_u_s_cet(), only bits 11:0
> should be cleared.
>
> And there is no need to mention 4/5-level paging. How about:

Thanks for testing this on hardware. In v4 I will add a patch that
drops the alignment check, and use your cet_noncanonical_val and
comment.

> I would not special-case the CET MSRs in host_test_msr(). The __msrs[] table
> already has a reserved value for most MSRs. Can the host write rsvd_val for
> every MSR?

From reading the code, KVM rejects a non-zero rsvd_val from the host
for all MSRs in the table except two. For MISC_ENABLE, the read-only
bits are not checked on host-initiated writes. For TSC_AUX on AMD, bits
63:32 are dropped, as for the guest's write. I will add
host_test_reserved_val() in v4 and handle these two there.

Thanks,
Zihui
