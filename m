Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664430;
	b=c49fN0vwcdZpyMExBR6d7dsyt7A9nRwfkPmh1q6cz/x7JFtaWS6BC6ueOJFB3M/s4Q3T
	 oWwZ9+/ubTZXA0fRYvjeoKVTCrk0cgRUP5VBC4zlwjK2Q0+fsm1apiF2POgigD1p1pJE6
	 KME9QrQ7nmn2taxGIJEekzbhQZSv1CbZc0VZh+OniMxL8ghtpshpPn2uxrzsK4muHXD07
	 J+cbG2kGTN5TPFqrC9JSZGcWGspW2IgZzNhgdGMU4CoqD/pk37qXgJUYb4MkgF47ATOvn
	 Nm7bvY3FBtKtyM1E449k5aTsLRcviAlM5mECY+k3JgLWnxPZayJQfxOFXhz+Z7K6+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=;
	b=M1zOe9XL3HFSCKk6ymO4Pz7rcQwg3EaxDIs5N8S0YwUcaeq8C4Mi+X8RiQhEudslAdv7
	 +t08DrLAKM68AQgWRwxIYkERTMIv+xMWs3H7CfovC41orwjgrwAdIP0jEPk4qH2cskdkt
	 Cc/qEpmpX12a0HwhAkjt9/rqC6eZzoBgi1ggxQMA6QwZkrhE5EqKAXJk9Ga2VBOqB8Lq6
	 0jb/ZIK15cTKPZdOMiTDytz+85Z36wQSG9umZJLOm5lIVq3oIn3prlk6aoqmLODZ4FRP7
	 J93Vace5FChZ+hR4IpSyjLd851lI542yzTZLn+WU/25+zv9tVSFHznCiVlmxzeRdoTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bwBmDp7w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/fuoYg+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D3C606A333
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 17:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D3C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bwBmDp7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/fuoYg+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVvwd887499
	for <kvm@vger.kernel.org>; Mon, 7 Dec 2026 17:27:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=; b=bwBmDp7wZpEpGJgD
	n6+XhDokwtz1fXAFdv82PZvc1IjbP57U+/DhzFFv2bJIKb4H5M0ZOhfcZ5MvbpGH
	deQGChgWZ8Iw+/MBJxkGDcdf6Tc8TdOYw8KzUt/fdtTJc4BQJ9C9eHfBFP6pZwBe
	apsOFVH4fszYrxq2fVA2lQemK1bloUk3FOR+CVSVyEaQoqdgZPh2+qsGwW7OludQ
	52+6RZZatle8lM+clvAvgHIcJB4iKMP4gIb8LeUdcKzOBz1LUAwIwISvkDWY5nIn
	VozE6z4n6Ymdwjceiq93hs54chXMnfVhgWn/TzE225Ppjdiv8AxsvL++j0+IXDfH
	yy9a7Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8j3sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 17:27:08 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso4991016c88.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 09:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796664427; x=1797269227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=;
        b=X/fuoYg+Mg3F+/i8c2+d9oQmt8qc12S0qJ8DVM+fPMB/D9v2N96j98KRvM0vNFbOa6
         k0MZYJkVmJv03muPZgQ4pwi4T0hT05CEnhakOMeviAklS6KE0blwHXIywuRpmaev/E25
         X5eOy/K/5tewXq/ti4sBp4lvm9E3mbHs6Ctpw9Naw0N6IhS0gTgwNfbBABvY5w2Vb91g
         GkNQS/HOnNWR8u2ng1jF6mqDCFFZisVxnZskzxqQm13Zl3oxong2CeWrZiNWbu0w++We
         CKSPgw45ksBmR2ZIdj6+wT12/SnhAh9bOZ7qeoAYOVAAofm1Uru5HNpNOs7uoj8gtqTL
         XOLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664427; x=1797269227;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=;
        b=ntVQ4yokR7G4l7mQ1r2w13n1F2ZE4jz76D8dbTTLtFQXrmp3EA5pgjuOwVTqd0/9GQ
         oWjVhll+loLNwHqzeOMRFzDur+lD7S08KLC0THFEw5kZUqaOoPYKEYArqAQyADM7JXnS
         f6yuhKqGL05kXRVsx6CEFkqfgWiwbSV0kyfjXI2OM+QwMRe40iy6sI8unZWt82GUeIUd
         khRl8cHpZtj6DRMppp8Dmkl7YyRfQRFroJJREy5pWm67BPKP4vRC4hBfVXeP7byKLeAq
         XPNVd1xW509axvRl50Psz2Q9DZxTRXp2CMWs/pOKXMJOQAUhw/hIPNmm0NCH84f5V2Vs
         6nMA==
X-Gm-Message-State: APuU4Z8b0D9TWB+WIo0my1JAmB2v34pcKCL1CfZ1yQBgr/3jT6Um22gk
	3cpFzY6dOi+M8PT9zrVZ2bv5qq1xYo7JPtOWDDjKz5f3HnGEd6XAjjS5tkgQyUwb0QJ6v0bIwvj
	H0rHCHemSAupBClW7FHxtysClNHAudVpf49vgRCLZx+dAnjp1F8Tqv78=
X-Gm-Gg: AZFdTZepwpn9siqhx/kjyT+SHNnOlGeVAVr3I7W8ai0DaRBDZfiJK5O42S+J6XuuJ1b
	hLIQuEsUqSVnHNNOUY+cGMEwwoe+rYqRBmxJz6T9kekyY10zjO3Wux//W/Yr3nWRuuObSfqG3Ib
	QV0uI31Oon3qXJcZVhUr8K8pehmezAn653suc8f8bqQhGM8Dz/gFpqAspqikIF+yqkFdHybFgrv
	He6RUee2Afsrsw1TLJpQGQPPVKn8SUlKIMBdhoTg6OlAVfYmtwNDEPz6pqciPuLyllnO27LXYlj
	PTehQXHX5puUi3ITtWp9X95J5orVHmPTKFRbXzAlZedUZQhBx0Kzen4gZAiMfJn/IC76Z/zTqwm
	HIWpRCYWClL4afuFhs4l669/c+xHYS05un5RwOBN0iUJJniCyiVTdJPc9UX9np+F0h4H8tjW4
X-Received: by 2002:a05:7022:b152:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1b5d70f632bmr10662036c88.21.1796664427321;
        Mon, 07 Dec 2026 09:27:07 -0800 (PST)
X-Received: by 2002:a05:7022:b152:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1b5d70f632bmr10661993c88.21.1796664426775;
        Mon, 07 Dec 2026 09:27:06 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm38740832c88.14.2026.12.07.09.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:27:06 -0800 (PST)
Date: Mon, 7 Dec 2026 09:26:59 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Suzuki K Poulose
 <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc
 Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse
 <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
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
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 01/11] KVM: arm64: CCA: Introduce Realms
Message-ID: <20261207092659.00002784@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-2-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-2-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX0pFvlFIKHCkJ
 Dos+dYgfJBBNaoOgsdxRDJQ7Jd+hpiCb2E01inlG7LkeqehJbbARZQzqpVH6KoEwahc6Wj5wO0U
 aVLiLIBc2ieAC9sItIcfNo/fPN2SPqY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX8UIhNrEHfqpu
 tANr1v0ZYOfTt7+Ra1mus59OK112Bkmswo2DEFTMrw9Yp8huL3DTQzm+gCGefZPM/ZOUygOiRCX
 9vmbzBuFYaGJvsgYJK9MCK3oyUKXIAbzTxHXoY1jKaR6cEe3PL/z6lwfJzBxODyQ9AIodXhrEgh
 TW4lcVUxNvbhQq6ibnVc+CrDwe275Q/ySHiRO7IfhUF/T064FUFRI03r6MzZ21xQ8jMHz5PdiA1
 r0H3jK8Jf4wn4fnQ7+2vaa+9eKZ812dDAKLLCT5RH4ri9M6GO77akg7qDH6+CCBochRKGdoZAQE
 ThauJAxwWv9eGSQ7tpquh8V0hkTy9TierSXJdLaKejVlMims0H6MdZqqYzg+/dKHMoQvXNOLPAV
 Jr6tnqcR4JFrSRlvuEowhqagetrLeezVx/Yh+oddllC51ZiuB3PkC3xuz+Opvka0qboxMiclJ37
 3QsAlEtu5G2sMOyCKrA==
X-Proofpoint-GUID: gDK40-7JdbsEEsvZe3KZzE7LxuPZeCsM
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16ec6c cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=_pEN6Og6HzJnBrj4nYkA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: gDK40-7JdbsEEsvZe3KZzE7LxuPZeCsM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059

On Fri,  4 Dec 2026 11:57:08 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Update pKVM callers of the protected VM helpers to
> check the VM flavor.
> 
> Realm VMs cannot be created yet; RMI initialization and the creation
> UABI follow in later patches.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 

One really small thing inline. Otherwise looks good to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Some colleagues have been testing this for a few versions now but I'll
leave them to provide those tags.

> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> new file mode 100644
> index 000000000000..67f16793b4d0
> --- /dev/null
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -0,0 +1,59 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (C) 2023-2026 ARM Ltd.
> + */
> +
> +#ifndef __ASM_KVM_RMI_H
> +#define __ASM_KVM_RMI_H
> +
> +/**
> + * enum realm_state - State of a Realm
> + *
> + * Mirrors the RMM's Realm lifecycle states where they are meaningful to KVM,
> + * with REALM_STATE_DYING being a KVM-internal state used to prevent further
> + * requests while teardown is in progress. KVM does not track REALM_SYSTEM_OFF
> + * or REALM_ZOMBIE separately as they naturally lead to teardown.
> + */
> +enum realm_state {
> +	/**
> +	 * @REALM_STATE_NONE:
> +	 *      Realm has not yet been created. rmi_realm_create() has not
> +	 *      yet been called.
> +	 */
> +	REALM_STATE_NONE,
> +	/**
> +	 * @REALM_STATE_NEW:
> +	 *      Realm is under construction, Realm Descriptor has been created,
> +	 *      but it is not yet activated. Memory may be populated.
> +	 */
> +	REALM_STATE_NEW,
> +	/**
> +	 * @REALM_STATE_ACTIVE:
> +	 *      Realm has been created and is eligible for execution with
> +	 *      rmi_rec_enter(). Memory may no longer be populated with known
> +	 *	contents.
> +	 */
> +	REALM_STATE_ACTIVE,
> +	/**
> +	 * @REALM_STATE_DYING:
> +	 *      Realm is in the process of being destroyed or has already been
> +	 *      destroyed.
> +	 */
> +	REALM_STATE_DYING,
> +	/**
> +	 * @REALM_STATE_DEAD:
> +	 *      Realm has been destroyed.
> +	 */
> +	REALM_STATE_DEAD

Really trivial thing...

Whilst you may expect there to never be more states, it is common convention
to add the trailing comma 'just in case' unless it is a terminating entry such
NUM_STATES that must always be at the end.


> +};
