Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856483;
	b=BZxxeWdSc2WxEQoD/5+wR/uL0XXbCETw3E0ET/mHAQ/Z1K55dQynSoFOEx1vtfSbydDx
	 i7YiSrBUyN6p6qKS8YKfePMmXzYgU+UO/JFsZGoXX01zl4hZm0NU8ZPoAvuxJ0uQcVcw6
	 /oaJeaLWpJpiAUBYyUMcThD0eT/pewMtwdBrB+HZt19BYV4oPPbo4jmgBkKRyvV3f8tn2
	 f1gP1KcbE8qsI3XB4149/QyFeAFuGiEkUm1OGhyHij5qsGjsjY5fxabGuhVkEMtD+y/u4
	 9FXBNiiqMCMCu03nq90BYiCuqLm5pKsb3p4IXo1OUauwPIcAOPVK3ND9Y5vkCvax2qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=;
	b=NmKdZTTr2f7MNcSLdapsKY/kmXfCKOJPjPivOmBn1lxJtPjUMfHhIsgwjU/mAl9JhlyF
	 8z2ybVXObVarZqZj99AV/Ev1uKh5HiL8Oso6wARF5YyhXfvERt5u4RRm8H8b9VYnRxUO+
	 VrYQyOgvNrCcdtAoNiIXggqumHx78Hd6LQ09zhfsh3idXOV70dC0OLjlQC5fmoM6c3wd7
	 GdVEVIDr4hWY0MS5051TJVdDLx0q3Xng6KQoCBhPPBUY+xh3/jScPtsNu2JJcMMncxGRk
	 DqT95TT9MlwEzuIozpB7ByHOFDuJ7wOV6NYVK5PMMYrJoN8EmrgvmWvL/236U6ptpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ayDG9us2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DmDJM/Zc";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84DE606A696
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 22:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84DE606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ayDG9us2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmDJM/Zc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9UC13135487
	for <kvm@vger.kernel.org>; Wed, 9 Dec 2026 22:48:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=; b=ayDG9us2hBiHzjaq
	21C9a3UrEHrUrpJFMb6NHxF4ozX5seXH2lsleUtbdtUb307Fc++Ll+2Kxd8INJVa
	09lawH6ReyqSe6M5P6PstMdaXqpU5onGxCpEFBKHsbxWEyLy+AVYtJ3xV4sSWJlh
	8vrt8RpoFpQyYGsQ0v4HceByvoOBgU1E8vR+jgnzv6wqgAVs4cMav57OfGwGiTY/
	s6Nq28VgmqoB6X5nWgDi6hiCsoM8Hzw63clc8cCfx4sF2R7Zbmk3d6dt0S38XN/T
	K5mDBmcLtX6fjYc4crZ+8+7rEHzq3RpLEjx8BVundi9OGopSoUk7pNHbVhB5laFp
	Qcq24A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521ayu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 22:48:00 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so467902eec.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 14:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796856480; x=1797461280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=;
        b=DmDJM/Zc4kGlaIQRaL3VEZWYKaJ7o4d0RxBB+iOaXE7DNLx3BJycO4BqwbUSbnMlla
         RoJcj2AVYYB0iFIRtrwMnlIrSQh80HLrksRACzGjX6aTBsLuMqKNWPpSwAt/ho9iB4dz
         RtTmp8gYojJCmdZf4iPbDg/5GyCumWGvT8NMMFH0O4Sya2Q4VubCr6o8xODsn1rq94FK
         47QCsxxhY/fKNjRwzlkI+ostRLqJO97vS+vhC2I5RlQyBYRxzznMD8Z0gnWmn4buQLMe
         dVKCthpTM5BvPhHPFgrcXmgV0hhn9anejIpaGhCY4vac4ik3vbkbzeWO+rbLJZn38YyA
         mhwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856480; x=1797461280;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=;
        b=rIbhNag7cZmBtyEYkhwTAuIFqM5Ofooe862XOILRwfyrUVNCHQF/DjaLq+wZ0uQK0U
         Ltf8cM8WtypyPsB/ZY8BjLUp6ZhuJAJBUdQCTpY1ujxjmFrdgJZnj+4JHSdun8E2H54N
         YVh7uoSVKt9MjpUZ9ASfeWX8Nu4T9OHv4gRD/ZrphenW2fU8sb2vCTJtUoPvg2lxMpg3
         TxHafow0R9Cyh7WIDCtv9grXDYMsI+2US54V9+2k/83W95aNhqsT6PalnzBRUFlVroUc
         S3j60/VI6gBQjdvfFA0EqZzwO9oqQu6uS1gZrT1ZzJv1aiwg/483lCiFyHFsui9BvPfB
         ecYw==
X-Gm-Message-State: AB4q+uHSytok3eAsXKvqy29s6KYM1Ay57Ocb1+4Vep96ACEAnc1kr71p
	JdmPY/02EphO3qcf5fjbGNRect9TYS/n2ApEUXRhzfXp9eemn3stN4Q+ytOMynz8FQZI9dA2i+J
	Zmr5iSVDeMO/DdYDHqdvyV36A2sY+rKm+/l0VQQOyRQuhIhcR8lMN+OQ=
X-Gm-Gg: AZFdTZciPvEVAy0btRir7IIjFlpxr10pxsaEg6JAVi7HwisVmQauwJsFsGC9weqaMPZ
	m7DsxPTWbL31QsgEcMHZ/OQN9XTI35i/stKHIJv91W8tT/4rRcA7TeWVBMOutbmDDO/ylTgjXXU
	8F2tW6TCmPFd3jZk2ZYXav/Fehle7tI/1C5oKDVheC1RNE9OheL0aDoemyLY+DRr7mXbDJo4TNP
	ZNF7U8Va4g4dmTAtjcu4mB1Y+EKDu6PHtHqSyoJA/w4dp1WwlzwdaXVkE+LsX4sqLtXdkzK9xQG
	G7bVlvvaPqtFkhoUhN+Hk+hG/NrL6BLJFozn1xt4l3U4O2TWdCJME/8o2gFZYSaEFJtYP9oeOFG
	09T6+SZiIEg8c1/eniZ8X9KzD6700W9JY4Me3InDrebCcsNhP5YntID1xSLCrVf/wKlOgbF8h
X-Received: by 2002:a05:693c:41ce:20b0:386:ea18:7868 with SMTP id 5a478bee46e88-389ccab4663mr834711eec.2.1796856479636;
        Wed, 09 Dec 2026 14:47:59 -0800 (PST)
X-Received: by 2002:a05:693c:41ce:20b0:386:ea18:7868 with SMTP id 5a478bee46e88-389ccab4663mr834688eec.2.1796856479008;
        Wed, 09 Dec 2026 14:47:59 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm12126918eec.6.2026.12.09.14.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:47:58 -0800 (PST)
Date: Wed, 9 Dec 2026 14:47:52 -0800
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
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261209144752.00003382@oss.qualcomm.com>
In-Reply-To: <bcec7c73-cd16-460a-96ec-240c3165f3af@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-7-steven.price@arm.com>
	<20261207110358.00003dbf@oss.qualcomm.com>
	<bcec7c73-cd16-460a-96ec-240c3165f3af@arm.com>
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
X-Proofpoint-GUID: 30JMqNVS0D5n-gAIfBbGvgr6--tWXwd3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX6QDDq4MIFjsV
 fEAVeq8/ieiRNASZ4L4wRvazYixr/N4KFyNGZ1dnJAon4sH1+hfGpLEdw4Fez9m2FOX8tyvHXbT
 2rJrSBVW37pHNXVt73Hdy0ow/U7eC6Pym6YmJCjsbK5f8vK7vbIjXHnl4CC84TZ82p1Rk/vzRd/
 BEDFthtwCc+TvciW3OD63RHlZi9inVnWsi4JDleLX1d9Jef3DWNfS6XEbC+fJGATgQEdOrzOqyr
 c4FWcvqR0A3St04bu32Yttx5CCe1G4J93vl2ZWHtezeJ7D8GT6d/KmGXhAJVjuVlYggMCcQgMwS
 +uQKeO7aQ+IVwePV8ZcIkOVJJ3gavzXEZVrjmmcGp+cdPPoPPaTnfNWYpELeWnDQJQvQDs0jMTq
 fqfI52cSIXFG7hhz4Z8mncE6BwJ81mwBQ+bBvzPnPmPXAXJNv0VCcYvzyYvLdmvySxSCdDvETXZ
 E3ypStJD7X/JPhmlbeQ==
X-Proofpoint-ORIG-GUID: 30JMqNVS0D5n-gAIfBbGvgr6--tWXwd3
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19daa0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=N7GfWNzVfFR1leTPmQAA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX4Pl3jJguExI1
 bicenymP+P22XpXf6zV+d5wdBIzw5iZ2pqGaGlUJWpqLnvS4wUr8qsmM5bCWdw9te9+fo80W6MB
 wQeBqYxTG8W7n1t8/IV1i2gQcSG+8wk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090086


> >> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> >> index ee16f5364b9a..f176ea9184d7 100644
> >> --- a/arch/arm64/kvm/rmi.c
> >> +++ b/arch/arm64/kvm/rmi.c  
> >   
> >> +
> >>  static int realm_create_rtt_levels(struct realm *realm,
> >>  				   unsigned long ipa,
> >>  				   int level,
> >> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
> >>  	return ret;
> >>  }
> >>  
> >> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> >> +				   unsigned long start, unsigned long end)
> >> +{
> >> +	ssize_t map_size;
> >> +	unsigned long addr, next_addr;
> >> +
> >> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> >> +		return -EINVAL;
> >> +
> >> +	map_size = kvm_granule_size(level - 1);
> >> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> >> +		return -EINVAL;
> >> +
> >> +	for (addr = start; addr < end; addr = next_addr) {  
> > 
> > As previous up to you but you could do
> > 
> > 	for (unsigned long addr = start;  
> 
> Ack.
> 
> >> +		phys_addr_t rtt_granule;
> >> +		long ret;
> >> +		unsigned long align_addr = ALIGN(addr, map_size);
> >> +
> >> +		next_addr = ALIGN(addr + 1, map_size);
> >> +
> >> +		if (next_addr > end || align_addr != addr) {
> >> +			/*
> >> +			 * The target range is smaller than what this level
> >> +			 * covers, recurse deeper.
> >> +			 */
> >> +			ret = realm_destroy_rtt_level(realm,
> >> +						      level + 1,
> >> +						      addr,
> >> +						      min(next_addr, end));
> >> +			if (ret)
> >> +				return ret;
> >> +			continue;  
> > 
> > I'm a little confused by this path. If next_addr > end is the reason we entered
> > here we destroy the next level, then when we continue here we set
> > addr = next_addr and there for come here again but this time addr is past end
> > as well which seems odd. Maybe if this is that end (rather than the start of
> > the loop where align_addr != addr applies) a break is appropriate?
> > 
> > I assume is functionally fine as is because that extra realm_destroy_rtt_level()
> > call will just be a noop.  
> 
> If next_addr > end then "continue" will process the 'for' iteration
> expression (addr = next_addr) and then test (addr < end) which will be
> false, so 'continue' is effectively the same as 'break'.
> 
> So there's no extra realm_destroy_rtt_level() call. But this is perhaps
> not especially obvious - so I can put in an explicit:
> 
> 	if (next_addr >= end)
> 		break;

Ah. Good point, I'd missed the next_addr = addr in the for loop.
Would prefer a break even so.

Jonathan

