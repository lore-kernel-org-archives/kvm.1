Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009704;
	b=yl2Yj/VTFajaJPtVzgUQwwRE2+oz5Nwf7LqmFvZY3jLuiZYfrMcq+gwkELvmjyQ+trOJ
	 Xr/QwNEtMAOZOMCJUIY/daLcJr3+C4Ip9C+nlXNy43st/alwZx0mNt7+uV7iC/975FVuv
	 qAECeYZgI7X+ym/sYfoZWqQL3NtilK6/XLm9HR987UnPjGiVNOH54k1B7Jk6MDcY5AP1B
	 ZkO57zjdM9wcbZ1vFNcPgh7BAgVh+iFKTA1bwAwqA+9uw4OFQ+W658YiUgcCR47iIEtKa
	 9WEUVzMrc9Z0z7OYfnDcrhbFi7D2MttxBuAhBYSbD5yWLCJXMskkDxWmTQBEqsZdEeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009704;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=SZeMrhlQp5N1Esb9fIzPeLNSjEqQMX4a9tjSt+psHA0=;
	b=uInr+ePj2dsaN/07j0wFMOwYbHubjShsJMIsP6TgH1dhLX+y17e7vi9HpsBeqXrIciHv
	 1mEZAKcYiyUykfH9cf3Dd45+vM/rcistJ7HnIeq24O1a2GMQZ5XUUQalpCau72tq3B8EV
	 tIK24TeDOpEoY/Y1kPpRcR19I7SwC4KUfMJgrXDnGcTgPXzl9Jhyslfbo8AwDyH56CeSW
	 I+0ML4+n7+L1nlk5WoSahnp/+BE1W6vnmJVTRx4HHoDq+x57F2OYsESRHPivOtsVzJq4B
	 3IR5cewjrPav8j2Mj9/FLqAZn3gyoxhW45YbrAK5vC5VgpScaT9E3e7HO4wGLIZFWcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nq0eIOci;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05C2606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nq0eIOci
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797009703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SZeMrhlQp5N1Esb9fIzPeLNSjEqQMX4a9tjSt+psHA0=;
	b=Nq0eIOciDaVfEOFlMRjPTVlZwJuljxn4xk+Iku9WPcTmHFSmYphDx1vsN9iMDfLCmxp5VP
	CdSbRB0M1QuOAOUdcTyi4bsLl9H2UyHakg0tjVNnOLRHtU7siRlhRBCuGMVwwZN0zw1q9p
	czjmA+B6PoEZn1WUwNsLYKx2roe4t1U=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-687-IXqG0AFgO_mge1YXxoyT9A-1; Fri,
 11 Dec 2026 17:21:40 +0000
X-MC-Unique: IXqG0AFgO_mge1YXxoyT9A-1
X-Mimecast-MFC-AGG-ID: IXqG0AFgO_mge1YXxoyT9A_1797009699
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5F5211956060;
	Fri, 11 Dec 2026 17:21:38 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id CDBE91956087;
	Fri, 11 Dec 2026 17:21:36 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Cc: qemu-devel@nongnu.org,
	kvm@vger.kernel.org,
	Zhao Liu <zhao1.liu@intel.com>
Subject: Re: [PATCH] target/i386: Add vmx-ept-sss feature for supervisor shadow-stack control
Date: Fri, 11 Dec 2026 18:21:31 +0100
Message-ID: <20261211172134.1157513-1-pbonzini@redhat.com>
In-Reply-To: <20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes>
References: <20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Fri, 04 Dec 2026 01:06:37 +0100, Dennis Reußwig wrote:
> IA32_VMX_EPT_VPID_CAP bit 23 reports supervisor shadow-stack control
> for EPT (EPTP bit 7, EPT entry bit 60).  QEMU does not name the bit, so
> it is dropped from the VMX capabilities of the guest even when KVM
> supports it for nested guests.  Name it "vmx-ept-sss" so that
> "-cpu host" passes it through, and drop it when the guest has no
> shadow stacks (cet-ss=off).
>
> Windows with Hyper-V/VBS appears to enable CET for its guests only
> when it is offered MBEC, and with CET it does not boot unless this bit
> is set.  KVM support for supervisor shadow-stack control in nested EPT
> is posted at
> https://lore.kernel.org/r/20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes
>
> Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>

Queued, thanks.

Paolo

> ---
> This depends on the KVM series linked above, which makes KVM offer the
> capability to L1; without it the new property stays off.  It is meant
> for the next development cycle, and I am happy to resend once the KVM
> part is merged.
>
> Named CPU models are not changed.  The current versions of
> SapphireRapids, GraniteRapids, SierraForest, ClearwaterForest and
> DiamondRapids combine vmx-mbec with cet-ss, so they would need new
> versions with vmx-ept-sss; I can send that as a follow-up once the KVM
> part is merged.
>
> Tested on an Intel Core i7-13700K with the KVM series, on top of QEMU
> v11.2.0-rc3.  "-cpu host" reports vmx-ept-sss=on, "-cpu
> host,cet-ss=off" reports it off, and Windows 11 with VBS and HVCI boots
> with MBEC exposed to L1.  With QEMU 11.1.4, which drops the bit, the
> same guest fails to boot on the patched kernel.
> ---
>  target/i386/cpu.c | 6 +++++-
>  target/i386/cpu.h | 1 +
>  2 files changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/target/i386/cpu.c b/target/i386/cpu.c
> index 40974bee26..ecec5c72d0 100644
> --- a/target/i386/cpu.c
> +++ b/target/i386/cpu.c
> @@ -1753,7 +1753,7 @@ FeatureWordInfo feature_word_info[FEATURE_WORDS] = {
>              NULL, NULL, NULL, NULL,
>              NULL, NULL, NULL, NULL,
>              "vmx-ept-2mb", "vmx-ept-1gb", NULL, NULL,
> -            "vmx-invept", "vmx-eptad", "vmx-ept-advanced-exitinfo", NULL,
> +            "vmx-invept", "vmx-eptad", "vmx-ept-advanced-exitinfo", "vmx-ept-sss",
>              NULL, "vmx-invept-single-context", "vmx-invept-all-context", NULL,
>              NULL, NULL, NULL, NULL,
>              "vmx-invvpid", NULL, NULL, NULL,
> @@ -2051,6 +2051,10 @@ static FeatureDep feature_dependencies[] = {
>          .from = { FEAT_7_1_EAX,             CPUID_7_1_EAX_FRED },
>          .to = { FEAT_VMX_ENTRY_CTLS,        VMX_VM_ENTRY_LOAD_IA32_FRED },
>      },
> +    {
> +        .from = { FEAT_7_0_ECX,             CPUID_7_0_ECX_CET_SHSTK },
> +        .to = { FEAT_VMX_EPT_VPID_CAPS,     MSR_VMX_EPT_SSS },
> +    },
>  };
>  
>  typedef struct X86RegisterInfo32 {
> diff --git a/target/i386/cpu.h b/target/i386/cpu.h
> index 3945e90371..03d8971691 100644
> --- a/target/i386/cpu.h
> +++ b/target/i386/cpu.h
> @@ -1374,6 +1374,7 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
>  #define MSR_VMX_EPT_INVEPT                           (1ULL << 20)
>  #define MSR_VMX_EPT_AD_BITS                          (1ULL << 21)
>  #define MSR_VMX_EPT_ADVANCED_VMEXIT_INFO             (1ULL << 22)
> +#define MSR_VMX_EPT_SSS                              (1ULL << 23)
>  #define MSR_VMX_EPT_INVEPT_SINGLE_CONTEXT            (1ULL << 25)
>  #define MSR_VMX_EPT_INVEPT_ALL_CONTEXT               (1ULL << 26)
>  #define MSR_VMX_EPT_INVVPID                          (1ULL << 32)
>
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261204-vmx-ept-sss-4e18f9926836
>
> Best regards,
> -- 
> Dennis Reußwig <dennis@reusswig.codes>

