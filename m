Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900758;
	b=2Hc+wEyFU87vExyzmZ/WnWbsUdc0KlHx36X2G7aMuZGTiOu4MKXWgz3cE8HB9GojN83P
	 a4J6KORHQZ+1XYaHGcuHWiambFipJdk27nFHwtRKkqc0IJFTBiCGn1aagI+sIPfp7EENv
	 C0L41a0Oa5va3IOac7TlwRV717YTRehjv0foJ08r9PPRw8bifCf3ysRVbUqXy9NZOBCdm
	 1L+jAeWS3wggUbQBg03M1KUbYNjdvjPCiZrRSGFICa6bGgOb0GaSIm8x+ploxwds5eIaO
	 T5iTwVjqoZhyVX+5DFqrs3MLER1S2S6rKR1/1hvo5cgAGedh2p/jUDqNLnPMfm5j9og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
	b=VZHPGNN1s2pstmLkmz+KUym465lOn9hCbo94BE4zzeQyFGYo3HP4lyyZMP6WcEUCbm8F
	 PHgoaJkrhqWchCar9He2m0CgaHygv+2PcKL3k3ZJkrWo4XqEgu/uJYNW8PW/Xazy/hRCA
	 g0RPQtq0ERrhLov9x76ulfYpYVwm/auFT4gfYeVxeLKzuDG2kBeRs1jui6i6wn2gqs2SR
	 Z8ntKSXSkO29WOS8y8N7sX4CcosofJYqIYxBG/3IE0tQ4yWV6QQWitjA23/NsRL26jilk
	 1M8CzMk5DHqckESwwpy4tzlwz6mAOxST/UXOJlOY7nhtNpFdttLclQ+t2efYgS1uvfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGCmQmC6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EkpMXjgR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419DE606A335
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419DE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGCmQmC6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EkpMXjgR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9I14c008979
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=; b=eGCmQmC6Ta3FAbRS
	iuPNMotcepOCZOeO1e6Ct/v/hv9qVx/edLdF05JPzB33DEZzWe7v/n65AAVcisdW
	jcRy2KpjqSBMXtT2AuUQs7t0/RvL2pXeJT84a9f9MUrBMz/YO7ij24kqDOrpJoI4
	WOcPoJ4qtm7m8386VuRVsa36Ib5wSyw0qNnNw6Pi23vHFwFESuPk9CzXICPHNgH3
	L5PLjm/KNFBrEYJC1KhrFUBxkhOazwuqQ3pBvn8LcoYO88nMbiiXuipPp7QdJ8he
	0msqK41mn+O3LSnDVw+ASQNpIZKmi0GHZZ/HWdLY7aP3x8jNNX2RF3X2KGtE29tz
	DgHI3A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg038nh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:57 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05c68629cso17675685ad.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 03:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900756; x=1797505556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
        b=EkpMXjgROX4aFSd3wodZelBcrgpYqxaOtFfwCf8JBIn5V8BFvjalvOhVwbcyTm4+1V
         RM8E4RB8WfdtPuzPwx6dM7EVigsEr4Y868gFmtoqdvjiLD5FUSNlA02xiGfRCdEqI74N
         tFYV5X9OLSR6jamAayqgko6m2CAvPDcF8OVbdjfF+etNeC+kH6cM97AmwleaX4ytUC96
         RPYKy37lTCzyFoQos3Rrg6hFCyaLzHKwiU6VAAoui0K5J5IPYgumQ4Kdde34EMnIHFdE
         KN0TnZodvmRGbvwg1aUi5+B7hCMAz7KKpaPcuX03ma+cnGMqzD3Kjeac/t1A1CqmXTYe
         mSOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900756; x=1797505556;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
        b=f48Y3YDI9u2jERJew3691W+qXzRaT4wl5fkZutE9XLfL2h5qOyOeCByOULnaKchOv5
         dpSJ6FdiyLVm/bmL4PhlGwecVovt8EriCb7tesP0ktXLeoYHW2y0Nwd0zbF3R+sUFvkh
         XcqN5E0HocT3eFZ+D6uWMSjibpzonpraDj9zdH6zD0kJtWldBaGMueeP3b5anMly9IMx
         iqtROmwW7ep75u02WOG9mWSXtnRe9a3oxJdMeyBqFE0M2Xkj9rL+jUlkLKpTKddRfdEY
         EUTe3YRklJBeZjlX9jLxaCT0WqKE5GrfYzm2Y7MX+gX+sA5JU0R8OxKNthdaQIUeEfCS
         5avw==
X-Forwarded-Encrypted: i=1; AL+hErFY2oPWgaUcAwHSDpthNgG6QP8TqHfclKMlcrlUzWIvYDq2ZAKFSVAMcfAs6ybmJm+IVSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVDsK8ivHR0Gc6Ra+3eeDJHFMfudOkzq2g+wg6d5IeZjnHuZBf
	l8VI2WEZNczYFy98JIwcgcKWHRV4ui9uQXQTELvhaqBqsjhHgkza75tjDhpdaDUKjB2bCjmkXNf
	D2xi5Kgr27ReKIqZcsL9qL9eEuX0gvehH1RwlSYNrTZ1apb/ZXXXAFuk=
X-Gm-Gg: AZFdTZfx5LK337LMysiJlis9P+HqntuIrQQe9uzCHLdyqONBHbfZsbuYUVSi3Lu6awU
	WW+mTRk+zbYtU7OiNPcb4aTE7PuFVu7ppV9R4/aavsPcovyLpjOmI+fNObVkHBMEgPB3OHGgZUJ
	aSgs+SnJdQiRBtn0nYXQwS2WAg3cydb47NvtnWBFAgncqKyN9TLDAmJf1f53E6rGJmzaBH67/I7
	AM9FpoEvDqaYDmSn6qpfF2yAP1XZSUf9y4aSyPDWDXbGPDGo647KKFWGYWruXbFvDjVlSJ6hIP4
	MLOJUgpNZZ0vO+GMlUvS6C/fPumMBrPGNqQGeyth4mIsRWamXYtd/A9ape3laSgeniXlQe1MbQ4
	Ac2i9GdF317KUYQ6lhVWhplHpIoiFgdudqpbg8QX4PzA7fA/LlKu+s/SbqLy9glbJgGLhmOS0Dd
	Tcg2cLAix+TwLt1+9qqzX2nltjll9HZ7tR3NroMk/XC84jhhwXW3zxRbMUTSKJ2bfq0A==
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr60847065ad.35.1796900755482;
        Thu, 10 Dec 2026 03:05:55 -0800 (PST)
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr60846625ad.35.1796900754866;
        Thu, 10 Dec 2026 03:05:54 -0800 (PST)
Received: from [10.149.103.243] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59eesm37780975ad.24.2026.12.10.03.05.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:05:54 -0800 (PST)
Message-ID: <dcf9220e-5893-4e15-bee2-74a5bfac63eb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:35:42 +0530
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
Content-Language: en-US
From: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-7-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zGndMWaOadOOx4asusHJc7YFZyOrXzwZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX29XuCVIGWZfa
 TNgQmhpLG13XK9xQpejk4KL43AhM0rZv9yjODezVDd/mLQm23L2Jntd8gACZj04yqEEPcJCKfLX
 hENG1NB+widjn7epiubh6+Eld26w+4vkZur2qAjYBTBNpSYXj/HdJsf1VXLhW0w2hWjeg1/DAFC
 EvkOXLG36SBezzpHoMgNQHvOTK988G11k+0nGaysOHSBDygSLZqFNPQ3CxiRe8yS8QbfWdRVPo7
 xpJcdAC/D4VhLIAXM2AJCt/BYieSNMZh/WwNX2YfezEgJzD9r+S7rKSgurZ9JhtkvJkX3qfojaF
 UrtLZrUlcvLnxaW174+h+AsGg98+K7QEblbQyvAiD80niH81t1pq8aIB8COpoqh+A70UaT7HFDX
 W+fRa7GjOGDICjEraxXsMxQE9kDCsEQSzrL6RRiIcsG5GcriYDrlv3WNshWlAkmr9Za1VBbmmBP
 D2KGDn0teZ5ccxgKznA==
X-Proofpoint-ORIG-GUID: zGndMWaOadOOx4asusHJc7YFZyOrXzwZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXzwlIJMwENAJP
 HmxIoi7Z4n9MBD1JfgxxR7pOD8yJBPnbDdWfqfI7OGEUxgBtT2IR2X0yUUOCPGwOK+xPzA4TCDw
 2QT9VouMqXyX+TmfXP24Uepra0DITns=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a8795 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=7CQSdrXTAAAA:8 a=cHH7yiFQxKbe7uhbWCgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1011 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100044



On 04-12-2026 17:27, Steven Price wrote:
> The RMM owns the stage 2 page tables for a realm, and KVM must request
> that the RMM creates/destroys entries as necessary. The physical pages
> to store the page tables are delegated to the realm as required, and can
> be undelegated when no longer used.
> 
> Creating new RTTs is the easy part, destroying them is a little more
> tricky. The result of realm_rtt_destroy() can be used to effectively
> walk the tree and destroy the entries (undelegating pages that were
> given to the realm).
> 
> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
> the protected IPA half, then use REALM_TERMINATE to move the Realm to
> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
> entries are not live and need no explicit unmap. Undelegate the root
> RTTs only after the RD has gone away.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
> ---
> Changes since v5:
> - Place RTT teardown after the mapping helpers it calls. Use the
>    Realm unmap helper directly during destruction.
> 
> Changes since v4:
> - Clarify Realm liveness and drop the stale start-level explanation.
> - Fold the RTT destroy wrapper, use a scoped mutex guard, and unmap
>    only private mappings during teardown.
> 
> Changes since v3:
> - Match VTCR's minimum of two stage-2 levels for Realm RTTs.
> - Use explicit config_lock cleanup in Realm destruction.
> 
> Changes since v2:
> - Use the actual stage-2 start level and correct the RTT skip
>    granularity. Free SRO state on final teardown errors.
> 
> Changes since v1:
> - Tear down created Realms in both NEW and ACTIVE states. Fix the
>    RTT start level, page accounting on failed undelegation, and
>    handling of RTT granules returned by RMI.
> ---
>   arch/arm64/include/asm/kvm_rmi.h |   3 +
>   arch/arm64/kvm/mmu.c             |  17 +++-
>   arch/arm64/kvm/rmi.c             | 164 +++++++++++++++++++++++++++++++
>   3 files changed, 183 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 8d23d542bdd0..d23ec620195b 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -58,6 +58,7 @@ enum realm_state {
>    * @state: The lifetime state machine for the realm
>    * @ia_bits: Number of valid Input Address bits in the IPA
>    * @start_level: Starting level of the Realm Translation Table
> + * @stage2_unmapped: The Realm's protected stage-2 mappings have been removed
>    */
>   struct realm {
>   	phys_addr_t rd_phys;
> @@ -72,12 +73,14 @@ struct realm {
>   	enum realm_state state;
>   	unsigned int ia_bits;
>   	int start_level;
> +	bool stage2_unmapped;
>   };
>   
>   u32 kvm_rmm_ipa_limit(void);
>   
>   int kvm_init_realm(struct kvm *kvm);
>   void kvm_destroy_realm(struct kvm *kvm);
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm);
>   
>   enum kvm_gfn_range_filter;
>   
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 5e34555d4fa6..37adc20f0042 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1149,9 +1149,24 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>   	return err;
>   }
>   
> +static void kvm_realm_uninit_stage2(struct kvm_s2_mmu *mmu)
> +{
> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
> +
> +	guard(mutex)(&kvm->arch.config_lock);
> +	if (kvm_realm_state(kvm) == REALM_STATE_NEW ||
> +	    kvm_realm_state(kvm) == REALM_STATE_ACTIVE) {
> +		kvm_set_realm_state(kvm, REALM_STATE_DYING);
> +		kvm_realm_unmap_stage2_all(kvm);
> +	}
> +}
> +

A question about the teardown flow here.

Could REALM_STATE_DEAD be handled in kvm_realm_uninit_stage2()?
If so, could the kvm_realm_unmap_stage2_all() call then be removed
from kvm_destroy_realm()?

Since kvm_destroy_realm() currently runs after kvm_uninit_stage2_mmu(),
I was wondering whether the additional unmap is needed for a specific
state.

>   void kvm_uninit_stage2_mmu(struct kvm *kvm)
>   {
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	if (kvm_realm_is_created(kvm))
> +		kvm_realm_uninit_stage2(&kvm->arch.mmu);
> +	else
> +		kvm_free_stage2_pgd(&kvm->arch.mmu);
>   	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>   }
>   
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index ee16f5364b9a..f176ea9184d7 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -102,6 +102,30 @@ static long realm_rtt_create(struct realm *realm,
>   	return rmi_rtt_create(realm->rd_phys, phys, addr, level);
>   }
>   
> +/*
> + * realm_rtt_destroy - Destroy an RTT at @level for @addr.
> + *
> + * Returns - Result of the RMI_RTT_DESTROY call, and:
> + * @rtt_granule:	RTT granule, if the RTT was destroyed.
> + * @next_addr:		IPA corresponding to the next possible valid entry we
> + *			can target
> + */
> +static long realm_rtt_destroy(struct realm *realm, unsigned long addr,
> +			      int level, phys_addr_t *rtt_granule,
> +			      unsigned long *next_addr)
> +{
> +	unsigned long out_rtt;
> +	long ret;
> +
> +	ret = rmi_rtt_destroy(realm->rd_phys, addr, level,
> +			      &out_rtt, next_addr);
> +
> +	if (ret == RMI_SUCCESS)
> +		*rtt_granule = out_rtt;
> +
> +	return ret;
> +}
> +
>   static int realm_create_rtt_levels(struct realm *realm,
>   				   unsigned long ipa,
>   				   int level,
> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>   	return ret;
>   }
>   
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long addr, next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr = ALIGN(addr, map_size);
> +
> +		next_addr = ALIGN(addr + 1, map_size);
> +
> +		if (next_addr > end || align_addr != addr) {
> +			/*
> +			 * The target range is smaller than what this level
> +			 * covers, recurse deeper.
> +			 */
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			continue;
> +		}
> +
> +		ret = realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;
> +		case RMI_ERROR_RTT:
> +			if (next_addr > addr) {
> +				/* Missing RTT, skip */
> +				break;
> +			}
> +			/*
> +			 * We destroy the RTT range for the full IPA
> +			 * space, after everything is unmapped. Also we
> +			 * descend down only if we cannot destroy a
> +			 * top level RTT. Thus RMM must be able to walk
> +			 * to the requested level. e.g., a block mapping
> +			 * exists at L1 or L2.
> +			 */
> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
> +				return -EBUSY;
> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
> +				return -EBUSY;
> +
> +			/*
> +			 * The table has active entries in it, recurse deeper
> +			 * and destroy the RTTs.
> +			 */
> +			next_addr = ALIGN(addr + 1, map_size);
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      next_addr);
> +			if (ret)
> +				return ret;
> +			/*
> +			 * Now that the child RTTs are destroyed,
> +			 * retry at this level.
> +			 */
> +			next_addr = addr;
> +			break;
> +		default:
> +			WARN_ON(1);
> +			return -ENXIO;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static int realm_destroy_rtts(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned int ia_bits = realm->ia_bits;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +	if (WARN_ON_ONCE(!realm->stage2_unmapped))
> +		return -EINVAL;
> +
> +	/* Root RTTs remain until after the RD has been destroyed. */
> +	return realm_destroy_rtt_level(realm, realm->start_level + 1,
> +				       0, 1UL << ia_bits);
> +}
> +
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +
> +	if (realm->stage2_unmapped)
> +		return;
> +
> +	write_lock(&kvm->mmu_lock);
> +	kvm_realm_unmap_range_filter(kvm, 0,
> +				     BIT(realm->ia_bits - 1), true,
> +				     KVM_FILTER_PRIVATE);
> +	write_unlock(&kvm->mmu_lock);
> +
> +	realm->stage2_unmapped = true;
> +}
> +
>   static int realm_unmap_cache_topup(struct kvm *kvm,
>   				   struct kvm_mmu_memory_cache *mc,
>   				   unsigned int needed, bool *lock_dropped)
> @@ -352,14 +495,32 @@ void kvm_destroy_realm(struct kvm *kvm)
>   	struct realm *realm = &kvm->arch.realm;
>   	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
>   
> +	/*
> +	 * Serialize final Realm destruction with Realm creation and stage-2 unmapping,
> +	 * which also access Realm state under config_lock.
> +	 */
> +	guard(mutex)(&kvm->arch.config_lock);
> +
>   	if (!kvm_realm_is_created(kvm))
>   		goto out_free_sro;
>   
>   	kvm_set_realm_state(kvm, REALM_STATE_DYING);
>   
> +	/*
> +	 * REALM_DESTROY requires the realm to be non-live: all RECs must have
> +	 * been destroyed and the root RTTs must be empty. Unmap protected IPAs
> +	 * and destroy any non-root RTTs before tearing down the RD. The root
> +	 * RTT pages are still owned by the RMM at this point, so keep the KVM
> +	 * pgtable alive until after REALM_DESTROY and undelegation.
> +	 */
> +	kvm_realm_unmap_stage2_all(kvm);
> +
>   	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
>   		goto out_free_sro;
>   
> +	if (WARN_ON(realm_destroy_rtts(kvm)))
> +		goto out_free_sro;
> +
>   	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
>   		goto out_free_sro;
>   	rmi_free_delegated_page(realm->rd_phys);
> @@ -370,6 +531,9 @@ void kvm_destroy_realm(struct kvm *kvm)
>   
>   	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
>   
> +	/* Now that the realm is destroyed, free the entry-level RTTs. */
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +
>   out_free_sro:
>   	kfree(realm->sro);
>   	realm->sro = NULL;


Best Regards,
Lokanadha M R
