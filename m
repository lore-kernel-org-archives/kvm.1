Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856662;
	b=rm6m3d7pBA4XiUc1aAIJQHECqv56+DZAI9YjgGuFcMAOywo7+NnMGhKH3sYCSO36EfI3
	 fKufVpu/fPbsg0mt0SAlMDIi+D0IVnJtD2h4YCoxwnQiPD0ohxrv3o7cSe4/JNYW6wqiE
	 tqTonp+8QubFfbS3hQH0gt+s9FC36B4AfqNo475R4pgmVnCeyMRzqGDcyB+o9oAILspU5
	 4hRjMpS+fpLSv4K4CHOfAsfrXc03JIGsojy5MTs61xck2yvFjrzyIlxMqF5N2MTEWSg+U
	 DAAhR2Lj8yr3K9mBA0LD99Lgq3czGtsefdAhpeKBVdsff5rFd7d6jr3kbnm2iULE1VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=;
	b=R52Fs7SKq4/Ybruqb5aNFiFMEf8OL4To5dWPeSjcOl5TaAIc4UWMnIIJKREDfFDk6zFs
	 JMNAcKy1gTL1t8NGgEyGGW5Cr+nF6jJNXtukfORnLzp/gAy30rKjNQbrp5B769yIp9hbU
	 0Ph9z+OJzOsYQCq6D4a1g03l9r46mHDu8fLcumqeCY+n5D3rJXQuMBJuwITmEHEXRGBbi
	 9qgyEPQ6PB6rcZxi1LMWSJnbgm033FjzurDPRmlSlZETQK7/axJbOH3F50yxJ4WwFFRdr
	 SgtnG7c11SJAhyWQUnVzJpJtdlwSYikXV98sRFwvR907RpKAn5BdrKRg53pqukmgHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FhVlPKnV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LKq1ZumO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE25F606A31A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 22:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE25F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FhVlPKnV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LKq1ZumO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9VZK3135497
	for <kvm@vger.kernel.org>; Wed, 9 Dec 2026 22:51:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=; b=FhVlPKnVtgCRNdXZ
	Y/B1V0+SY2PtdrgZrYhNWZCNykxlecTjsxjIeR6+3xhye8JPalmpeA7uAlRQTZ7Y
	VdwjTNtzxgiD0ZiM4/Zcic8VtSPboe52cfpJFx0SJJWBdxrEHZQj3SMoe5kLOqfo
	6kraOnm/2bHO3NVm4i0ZlyN8vhuXMltLdTSvvKcWnxt+RwER16MgqL6VcCa4p5Bi
	nE9hyp2biaY68xODstsduDm7FLPWFfjnrB7oCZZq+YbxarTHi89qqjpZGUEAwBpu
	C5M6nCnHIENtOdQDbJhbOEVZgD5igPVpS9rOnxU5VrT2vgOu1q4aXYaDsgmAgps2
	62KAVw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521bdw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 22:51:00 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387504b29bfso4353682eec.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 14:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796856660; x=1797461460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=;
        b=LKq1ZumOhBT9qLHOrsUdQQIcuI/B+kHPHNIzTb9VBReNaYIwzHCoTXv4kpE1rv4Rgd
         wC3FMseYjaBsf86zw5c4FjKHw0zS0fNef5rkkdATLEfVBtcjOU/kvdNt/x6V6iuT6sto
         pSWFBz4Tt0n4oMH5NwCF1Usqg3voZGOzgKRZr8S4WfcRJBvB8tUcXAOhA/LCia3iSRzW
         RAZKvRqtsV7Q8Lj+hpDzr6YbXcAkVQYlGWW+2qf8kYOC3OHSIsYJLpciTy3Htc45YiO8
         YztRbOAxQfk/IWZDRwjiSE04yjazAkzXgFV2c3XwyJydWsYjGQKQiEdLr0rOSnXh6heV
         T4ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856660; x=1797461460;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=;
        b=qShHZrpz/ePv8nOY9ReNcQwno4S6fTlgglzUyiRrLMieXY3DjdK+A1MWAgP5zVaCNZ
         CvI0lxwLTWv/H1PbvgMODJ7b6/P0VI1YK6PzcpVJ6rfJBUFjXyTiuITsxBH6vEuLF2nW
         1QTDyoEisVRK7BpCq153FiTcfynTdpJZFHboZ3Baza42Txd1WCwowNDOO2gDmdww9icw
         lpLwnZOV311KZXo3IN0BunyBGid9QbaR3MGc0V5+YpgFPAM1IesSW/oduKDc+MvtfzsQ
         NGkgoN7flVfPIyKc3uHSAwoOci9/mMygMeJIqUttWSQ3Tkzi3CdGtxAuSIaMo2vXTozn
         MnYA==
X-Gm-Message-State: AB4q+uFzzjZsVtDWP/oQNJmAtmKu1psSinfpFrPIP0dQ1Wbj27FkRtcl
	tQdT+ejsObBCBrM1IPFnVpQTz9dLA/Im3Ts1z2YD0lbRHHSoTKAMUKX0IIASxHvArTdaoy/GzLw
	WvYznX/5qTNfI+Rt/4ycupbnhQNqTp96pHOhQLqbjmW6cu/om6mDNO5U=
X-Gm-Gg: AZFdTZcYrjZ7CloC7gdccb/ljAULtum5KfCtW7p6CATM1jL5pRr9pw+7bpk77r2aLZq
	ES005uAlGLkP+bqMCQXh8o86Hdh5VwsEWfVYwPdl+OUicwJPD/zoayrXLR6vV/lXoJlKswJAhLv
	TnSgICEdFR26GdA9czFxAlGRrzJZDIGjZJ5SIMkuFu787KpoJ+QF4sm661MqJzJZVP4zIMOdbT1
	eh4iqPg/2aJpYgVV94wy12eTfHgYFzrEj0CgMU9pG2uZ47eXkvlxDlxCJOGwXwTlq1Y/hNjnJZL
	WoX/rRLD4JjQ0UV1O9aKJd5egiqavRSlsSwdQ+ww8JcpRnfKueYewQeeBuouxUF4mH0KZlVtZ6m
	gwJ3dJBk5RdCvw6/c7EA6HjkP2ts/vVXi9cbGZVZGXdg8lbPFQMCj3UNlW47NAr98EZVYkdpJ
X-Received: by 2002:a05:693c:41db:20b0:387:4a97:57a7 with SMTP id 5a478bee46e88-389bc36af5fmr4118525eec.22.1796856659529;
        Wed, 09 Dec 2026 14:50:59 -0800 (PST)
X-Received: by 2002:a05:693c:41db:20b0:387:4a97:57a7 with SMTP id 5a478bee46e88-389bc36af5fmr4118480eec.22.1796856658893;
        Wed, 09 Dec 2026 14:50:58 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm12149887eec.6.2026.12.09.14.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:50:58 -0800 (PST)
Date: Wed, 9 Dec 2026 14:50:53 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v6 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <20261209145053.00004e24@oss.qualcomm.com>
In-Reply-To: <035fc182-54bd-46bc-975d-49351fb5eb85@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-11-steven.price@arm.com>
	<20261207114242.00001070@oss.qualcomm.com>
	<035fc182-54bd-46bc-975d-49351fb5eb85@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: dS9kTXcYjMTrGdhOb-rvJVdKxaOkc1h-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NyBTYWx0ZWRfXwp3mKEz9U8xA
 s6ITWF51cy5Gt9gGsuML5LK5cweibTKze8rN+HtY05XjgMChI087LJ99RPwcI+xheRl05HgU4he
 J9z8kJuz/RdyQMT+DHUW/n6h0NdkLf33Z3XXe7im1oURP99R2jpMxTrO6utTGRap6jrPKGO6NwB
 HrQ9q7RGGuQtvUVJ9OPBnG3fElBFz2V9Rb3jqHlt24lIrdBeKQt0K36UB18Nv+FQi0FzkM+IiAI
 9oW2jLcFT/91xGrZV0MleKooNecnKROjUF7YW4CdY2PWncb3eHzmw5zp++7mqqCQvCYv/TOMxPR
 cacKCRVt3iatuENOIpGXmW5hzg+Z2qUq/prXPIGcz+Gkco0WqmQC0eAzl8QAtV+NLGu7x/GheXq
 J5ySiWGdHPJ3JGwmfqlBrZVxQaBIlwBulHD/orPU4smeEGsvMxNZ3E8JKCiPR8lrwzIJtK2Drit
 swDvOMvYnwVCOuIorng==
X-Proofpoint-ORIG-GUID: dS9kTXcYjMTrGdhOb-rvJVdKxaOkc1h-
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19db54 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Pwi7KILTxPg82jhz0mAA:9 a=CjuIK1q_8ugA:10 a=O8hF6Hzn-FEA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NyBTYWx0ZWRfX1kZuthNRdWSK
 GAruB2W01OktREjyxZOh1av3T+rA6VmBZfZIBoMROTz2EOLUALaZH0CLggJ7DGpvnnDuv4Zzdyr
 4n4gIxykMAMc8GG1IXy2AFAD2IkeH8M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090087


> >> +static int realm_gmem_abort(const struct kvm_s2_fault_desc *s2fd)
> >> +{
> >> +	struct kvm *kvm = s2fd->vcpu->kvm;
> >> +	bool write_fault = kvm_s2_fault_is_write(s2fd);
> >> +	bool exec_fault = kvm_s2_fault_is_exec(s2fd);
> >> +	bool is_private;
> >> +	enum kvm_pgtable_prot prot = KVM_PGTABLE_PROT_R | KVM_PGTABLE_PROT_W;
> >> +	phys_addr_t mapped_top;
> >> +	kvm_pfn_t pfn;
> >> +	gfn_t gfn;
> >> +	u64 mmu_seq;
> >> +	void *memcache;
> >> +	int ret;
> >> +
> >> +	memcache = get_mmu_memcache(s2fd->vcpu);
> >> +	ret = topup_mmu_memcache(s2fd->mmu, memcache);
> >> +	if (ret)
> >> +		return ret;
> >> +
> >> +	gfn = kvm_gfn_from_fault(kvm, s2fd->fault_ipa);
> >> +	is_private = kvm_realm_is_private_address(&kvm->arch.realm,
> >> +						  s2fd->fault_ipa);
> >> +	VM_WARN_ON_ONCE(write_fault && exec_fault);
> >> +	VM_WARN_ON_ONCE(is_private && kvm_s2_fault_is_perm(s2fd));
> >> +
> >> +	mmu_seq = kvm->mmu_invalidate_seq;
> >> +	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
> >> +	smp_rmb();
> >> +
> >> +	if (is_private != kvm_gmem_is_private_gfn(kvm, gfn)) {
> >> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
> >> +					      PAGE_SIZE, write_fault, exec_fault,
> >> +					      is_private);
> >> +		return -EFAULT;
> >> +	}
> >> +
> >> +	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, gfn, &pfn, NULL);
> >> +	if (ret) {
> >> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
> >> +					      PAGE_SIZE, write_fault, exec_fault,
> >> +					      is_private);
> >> +		return ret;
> >> +	}
> >> +
> >> +	kvm_fault_lock(kvm);  
> > 
> > Worth a DEFINE_GUARD() to make our lives easier?
> > Perhaps a follow up though given those patches sometimes attract more attention
> > and argument than you may want to today.  
> 
> I'd prefer to handle it as a follow up - and get this series progressed.
> I can imagine arguments since there's an if() in the lock/unlock functions.

Sure follow up is fine.  The guard would be on the outer object so we
shouldn't care what lock type is taken under the hood. But indeed
a question for another day!

> 
> >> +	if (mmu_invalidate_retry(kvm, mmu_seq)) {
> >> +		ret = -EAGAIN;
> >> +	} else {
> >> +		ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, PAGE_SIZE,
> >> +				    prot, memcache, &mapped_top);
> >> +		if (mapped_top > s2fd->fault_ipa)
> >> +			ret = 0;
> >> +	}
> >> +	kvm_fault_unlock(kvm);
> >> +
> >> +	return ret == -EAGAIN ? 0 : ret;
> >> +}  

> 

