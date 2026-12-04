Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389883;
	b=ZlZGRJhnlmsijhRLahcFK1b9IBy9WMsUneACXAW77Q8WqA9AXsmUtIJ+uphw4gk/QB+/
	 NghaPVJTEJNOkV3crI4HTSlpzD2z9nwv0GgIxKxgKWyWjqxgidVDIMFtv8txM9BlhNdEG
	 jovW8OEOe86RwGlOKtQWnqw+ThNcEmYOmjVMPNouMykNhXfp1mk/fJ07BeOTUlyPGxMpq
	 17mZxVBZpaV3mSJxBRRLP5mQSSU3utwd685IKaJlSCkw+enhHs84Wg7vCspKGrqj4fN/d
	 HvI5yGiZhkbsifWPYecQkxSSFszQjAlYbtZPDli3FOSfbsmN43lx/nBDkdpCQgIOE8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389883;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=XLpODxub8deDJvTLTGDHL7oo9k5AA3DkAo1rygjHESo=;
	b=eaVgW2i1Hnk58PfryBVb9sAwWOrHl/hoTqV+tKh2shbIHcZQU6bfl6f9005OOwQxzL+J
	 qNy4J2/6ZU63H9WcEip0VjZvW587B9OyVQHu4DX7XM06evjpXOCqiEKTsiHu9ZSPfH9e2
	 DXtHTr1eEcEjFvlddAlHyRTk3OdvLAmOcgewn6vU/vp8/NpnZjNuq9mNuJ31QqjWxzOBy
	 L/x+ATZsJaYcuYdJRxLEFW8RbLtfhx+0z468WNEv0g8Geb3T57VWvEukGt/o7nCuo+Lz9
	 9EmYzBwsOaHiiugA/wlUYocddpcLYID78MnNNorUukt1SlZ1U7YeVfQOJWjELl9scCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6LuF6dg;
	arc=none smtp.remote-ip=95.215.58.36
Received: from mta1.migadu.com (out-36.mta1.migadu.com [95.215.58.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01843606A33D
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 13:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01843606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6LuF6dg
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fGCcfr2MmNTQH1tJdOsnZpFbuvJwhokqWtvqGvVprBM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796389881; v=1; x=1796994681;
 b=w6LuF6dgnQsNE7wB5yaYinUYIBEy0JFd37aDScvRtwcZuA8MHrscJDZjUY1F79YpxoxTww+0
 Xd+xguDFURR/WRWebB1UwqzPqSbt8fP6T5MgVvmWJYGKz7HV8g+f7+pp84KLefqGozMQG1c5t3Z
 iKAYcVBXYYdSaJCDpf5H8/w8=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 76027139cea0be8f;
	Fri, 04 Dec 2026 13:11:21 +0000
X-Mizu-Trace-ID: 76027139cea0be8f
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso6396e87.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 05:11:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0iJniKtgkwKnZWTFpSAhAbiuAFnMimvm7Mw3C4g7iSVZECMh1RfBrKc+DpDKsce1YaHw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ga1uSy5t3TkiU0Zay8iEB1QYQ+QsD/0AY2h38Lph92noQn6j3
	P76TCBVXUr2dHk1sywCRcBtXUjrvEelRNQx6IhHrpwfoXn7+z2jjOkJ378SrC6S9qZaThSPycXP
	zMxy01hQp4jqMQyWAP7O7BQXB3uI+iwDTNOIykqg8
X-Received: by 2002:a05:6512:3ca7:b0:5c1:4bd2:df42 with SMTP id
 2adb3069b0e04-5c3853721e4mr81999e87.12.1796389880016; Fri, 04 Dec 2026
 05:11:20 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
In-Reply-To: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:10:43 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzc_jW==ohAmGCt4kmrOf7dNc=SRhdD_KJankubgT-PEA@mail.gmail.com>
X-Gm-Features: Aa3M54oOlvjyX_6YimEqw110pXHtJsxhj58J0L4xE4wVuC-7MRa3LKOjiZw2Q20
Message-ID: <CA+EHjTzc_jW==ohAmGCt4kmrOf7dNc=SRhdD_KJankubgT-PEA@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Colton Lewis <coltonlewis@google.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 15:36, James Clark <james.clark@linaro.org> wrote:
>
> The vpmu_counter_access test reads the maximum PMCR_EL0.N from one VM
> and then creates new VMs for each number of counters up to that limit.
> If the test migrates between CPU types the limit may not be valid for
> the new VM which causes:
>
>   ==== Test Assertion Failure ====
>     arm64/vpmu_counter_access.c:483: !ret
>     pid=9165 tid=9165 errno=22 - Invalid argument
>   ...
>     KVM_SET_DEVICE_ATTR failed, rc: -1 errno: 22 (Invalid argument)
>
> For example on a Radxa Orion O6 with 20 counters on the big cores and 6
> on the little cores, this happens on most runs.
>
> Fix it by pinning the test to the CPU that it starts on before any VMs
> are created.
>
> Signed-off-by: James Clark <james.clark@linaro.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
