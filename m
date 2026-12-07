Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670419;
	b=MZLtr+rnkGqtJ1syyafp83nCMyPyWZwX64FGF/mwNyFxpbCDdM8VBI/DlUL7cedMb34B
	 SuiQwU+F9K0G99v1cshmnYMUQMVYXpV+EuDBbkccyytY3mJlUV/fsxKqxJMZi0UnhFgHp
	 DOoXQfcmPuVKEmIz9O1W4rmImO3LuSHLafArzHlX7BlfKKV/zpebXvoXuKK0VlqJrHUhq
	 dEmpPM4Lg6OqH6VVE5b9aMCkRAlxmC9dqfmF/0EwBXl4lbMn9EKtfrdyME63bda2gyykf
	 xXicAvtBWN705BfYnMep+V94wyfLbWoKb/lIDyYcEW7g/N8+WIhKw5DLjn+YybUWzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
	b=Y9515O1rLwyG+i7sM9LWIhaxzWmz4ihNuSpnL14XaHjm7JZN+kA65SNWQK76thIJgBEC
	 DVnbMP9jEUgoNfUSbwhsFKsVDM9FmGqhg6PwbUr/x/74ks+AGI/n0pAhtesd3hvdUNJef
	 i6btvmR/OnT4kJ31pFpkwXnH6uyKvcEt58kOYZwQrJGKwNlkjoUIL8z/xQ0NK2HSl5C07
	 aTXmI028DLJFCUqlBcXi1nA7iG23T3FvqfV3KfK1nzWnUYpEEuUi2se8JbffvmEVXSuqk
	 D80ig8/m1fpJluVDVCnhFQevuJwoyrnPdzTzImV2rUb5ShFcFqjOG9P0en/PRc2+S1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EALfDnY6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FCA606A330
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FCA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EALfDnY6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0WOR402790
	for <kvm@vger.kernel.org>; Mon, 7 Dec 2026 19:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=; b=FK8HIKot/nmLFqLJ
	uGScMIT/aRGd9/xCK3C3Ex0MWH73dyCI5Gt/Eyc/kRUX8Aa+zw1EuVP/Jyx+U4P2
	CtaCIOOxmRBBNGSRgMb4KxOj2N1Cn285VZW7J1EEQOhYP7IxbsXUaujtbTP09nvW
	cthoCKnM7/nHPT1p+mE5KmP68f1SvRoGYARBmXcY3Um/AsfrhPSVxq/uLK6fB0zj
	1PujyQoARRN8jyrIsmCHExeZrqbxQK4vGXZyuG/x1xl79CAYnDjPIJebeA1YLYaW
	MlFgsOsVRxEcYppjrPQpIbcccNC0/W3qwalqzs7Zi5FfM/guZTT6bw9KdePrhXsr
	mM5D1g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh270n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 19:06:57 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1368812b3a.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 11:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670417; x=1797275217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=EALfDnY6sg9qEX2I1yRRvjhi9YY7+8dpEmAFKhL84S4qBRK4A5uQPrEUbLpYaxHjJV
         TSqlGtM9LWAA6nE/E6/TWfBwdJhlyDFTBO2qT7GOHVQ8Q6YgY/0dq5VaMYfjNEvsBUbn
         iIBlh1D0GGvfCAB/DlLXyUZmQ9cjpG5gKamksgTGYlXfZo3GoBIS2zhjsp+KuIU93sKs
         mPQbGasToGsQe9Pk7CmMiVbFQQZ1fLLR7iGagKx1x3hO8pPdjvfto01vZht5LJGJr+Qz
         0OqCO0pdBwuJ1wXcZcF5lFAfCsTxR6gKFZhIYehpem8VdaUJfVGq6lHdEnYO9oCpfyW9
         IDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670417; x=1797275217;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=DVwCzKhC7E4VVWPNmDyQit275Rpu+bo93XnJIDhJ1kZB9/wjVudstpFkQFxdjF1BSB
         sHYI7c7mu1muJKBeuAQTgiCHcWW30TPtY+L2Y/d+eqwWEOJYOn77YI2ZcU8Hi41z9kmI
         8g/kWufLPyrhdc5iGKV/N+oYgntrXfcdPVPtzESakNoEiP8zmrt1e5yW75xIr8viC9hg
         rB1I1HuFvad62kpsOt+imROTDo6BXrgqIXQyxCNhSKP8ekIpRmI0UmacWvOhyX84OxXA
         sLJArPlDR/PrKWpDEk1l3+Nvv502p/CU1NR+XjaTUNjT89g/mZPdl0YOJEqZKnWF1ZB1
         qebg==
X-Gm-Message-State: APuU4Z9zaImFHWkOQBerilJdLjbiGXGosEpL7p3eLUsh6pg1Hgi+jOZb
	AV8kIeBxbAN3LKTB7HdfKR229KMwHtOvEPhGfpWrOl8YAws4Ve0EJH81sWCXR1XD0PR3clFe38r
	mUIZk6hCdFo3jXp3srHfqUTV5rMKNP6VwjnWFQL9bfEWoVbc+JzmGf7Y=
X-Gm-Gg: AZFdTZe/go3dSJcrIpU29dANjmW/S12RA5ae6psY6JEKWc4sNeS1jurSMivIbJ98AwG
	aXCPrDeozbFdiIQJXYN6XoURLOXM7SCINxfbWnk3zzFYvgEradMR586yzBdeU1f3ZjKAKc7Prov
	Iz8pOtscI2mvwN2ZrbjtDAo5Wpo9EUq8yYFpMYrFKizPYfxPAcvhavvbFUZ5SsME/gDOfBvya02
	Cila+cPeFJEK9l046FkPHCdi30pvv+FKXDHlOJRjF5vX/3WD/3B1cJxx+CcAt8kjrFmbXbD9NtB
	aQkOZuyp43ur+9pavyJe90DhjUWxZ69Mgh95wG+aKg6RPy2U/WMo6SMlRR3F7IRsDJZ1RKimH/A
	4q+l6e8OArxZ+4f2R8n/zrWV0mRdQfUsRGjO4cz5qqTJ3CbQQhfJwv2l2L0pIsi6MSXSNNuKY
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094050b3a.21.1796670416727;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094030b3a.21.1796670416325;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm6655589b3a.34.2026.12.07.11.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Date: Mon, 7 Dec 2026 11:06:43 -0800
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
Subject: Re: [PATCH v6 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Message-ID: <20261207110643.000058e7@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-9-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-9-steven.price@arm.com>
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
X-Proofpoint-GUID: PTREGToHBv75esdQdQvDZoV7SPZWgD69
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfXzG5SHMWUTOhP
 Ju5TfCIkLXX6OFXDiySjMjysUqYMrecaud0TUjj7mwaDXNt0tmop3n2CphHyYGESvp91/2j861S
 XxlbVDgBB04pxznf/SLw/JgnJWka6Sc=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b1703d1 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2Y22e6xi06-A1RESWDQA:9 a=CjuIK1q_8ugA:10
 a=IoOABgeZipijB_acs4fv:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX9UroOrRfcIux
 aEOBEn7GR9al0x5haXbB/QY8DvDGZTxfLhOSvkcicuphpzELgRbQoiePpUJqKtljwZvbJBLx3fs
 KrhzuX06v+XaqYlZZH5VR24GLzp87yNIcmdmmM7bOy9O75nXudFmNcvRyCZLg8fEKCkIr3gmbFF
 AKahWNOtcpWcB3YCeDzZlRZ3p8QafbkTfLzv9NJC9/yrMcUkiCFBJ0D4pe7At8OEGMYFTVnZTNq
 jQGJ3osPzT2sMGxWFP67XfYIV7fRUbxJYjxQ+E5Uj7T9xrxs+639NGdvsrPI7VVwacy1Uu7OveO
 AxvQfRrtuFdUweDXj2D67bfDfButn2m7Veji5e9AW+ri91FfeMhC0bcmV2e4OL6YIesxylKDNxB
 9nYiE8BkBTvGmDjewviVix/+0BthbaLQygSeaj/9F5WIS0v2EdGegoVd0ivklIfak7bQouBLRtN
 /m+igMxBKvA11N92vzg==
X-Proofpoint-ORIG-GUID: PTREGToHBv75esdQdQvDZoV7SPZWgD69
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070066

On Fri,  4 Dec 2026 11:57:15 +0000
Steven Price <steven.price@arm.com> wrote:

> Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
> supporting private memory. This also enables gmem_in_place_conversion
> for arm64. Guest_memfd slots are therefore marked gmem-only even for
> non-Realm VMs, but non-Realm private-memory requests fail the VM check.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
FWIW given it is so trivial!
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
