Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455646;
	b=uTQrybUTvIn0QBMa0ZvdRPrseUFelJMSMPjWIhkfUrwYivcUHjEPxJ7Fhqeoe9MaOTCa
	 0qGdjvKEojhtwKveKcUgdL8r8iwanoBoMzismA50GpZV+f1PvKhyrd/DfTogrxysS08Dk
	 IpgjqWDyEAwW6JKtStZZCgOk9bfONYTOwkf2M4BoBNTAxGWEx1E5VNZPBXz8M/HC5uAmv
	 Ahi8dfbGiHxE10T6VqD1FvjKqyTDaKp9f5ma9AEGymPaTFQ4n5bxeHcdS2OamnTd88+Dj
	 ZZDHZgB/4KkhqtORCbmA4g3BQiv9dWrz4G4oAgOUHFzURogHyBsYOy3xYvV+9kui7yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
	b=L4yGGIvos5SDnDgLPCs+4dxv49u4pb/U33L+OTXf/BozmQdn0iJulkErjfwikzf4iUyZ
	 fjr6CmyqIz6jdbuZYup/EjjRXgEaAsbjF0cOl57jvs04xXlVCoTpYhCOmmXGwCUHDTiU1
	 +BA8KUjf0HaCSJ0rL5aPmg27w8XknIx4J74n5htGViQtKR9XD1yzkRMBuPwVh2UpbsGqi
	 Dp7uezPbAuv8ObNP6EWvdCqA36Gf7GS7hVjnYZAR3FKaxFvEflLPI3IdrOtImmfAfl1s0
	 K63QO1HoRIUrKkT9xS/l8WSwnCOuuHlVmBI1uN4oOXWkzFoc2Z9FgSPWWain1PAOaUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm8FM5lV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54E0606A68A
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 11:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54E0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm8FM5lV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS8BGfl197067
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 11:00:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=; b=cbizKO7hirOWb+2S
	wo1oc3r8e2aoHroo7oPs1E4nElpanl7+5zmxZMpVcYIs4YWC+kCMgwUgZnllDVfe
	k/vlkW6VFpAsaliTvRirlXew6aYaTKYDmq7IcbyZyi4Px3z2Uoaod2dgQa+V02Mo
	yFcAem8pA/fYLgNavwywzVIWt3lS40kqsO5XgEVgUBJ8xlbtehJj5RbR6DcZfUgO
	+oQCP9i2gnf0GQQcJifWFrmJvFyawXWryDeq3DSQ1vXXB9Rzo70xpl9eVYT46awg
	zNP5GdEkXXQ6jYffjLPTpOBDnFnOJkEsvLn1UouHIJTcKRkKPu6S0O30M7UiOkmb
	zJcF7Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rrfhr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 11:00:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so77609615ad.2
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 03:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455644; x=1799060444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=Bm8FM5lVCAYkZFoRta6Fp67Sd69UqRs1ftPBkJJYM8RDOmGUvtA1CAUSq7v3nmOkv8
         gmKu++iUYMJOgGNITFAglHkV6goBzdM/GIQi9PxPsVvs6rr09mpjtVbgx08hnnfFagNz
         JL0+T7JWogZEy1DfIFJz1H3DjSk5yND1zJpzzllrmQofkVtkiz71clqZsUTt6hJM0SqY
         AVkQz3l76VOLJkyCfJSV0vtSuvyYZRfRhY1r46GsuVDaS0FHTfSJPNs1WztawgTx5Z9u
         NJW9I8wH9WraOP7Mx5l2B1K73gHtD1chm2H+fFNNQ9eHIX1PnRVgLQfevZMaTUwumObM
         a3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455644; x=1799060444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=L6icYfwoDrho7CUhQvdhjZMwhK0ixGbJF5IJLczAw9gDGVKoZj8ieX5dLRecgmTFG9
         9+lDPYtwTq8gYAIBuAhwAwVceGx4SOjNU6AB3J+dmd0qXi3sUuFgwuOwgvDeftHSftHh
         baJL4e/1wzunSqL2JgWzPiuZQZsmRzNE+CHRxH3XEY/nAOPlK2EElADqnTZn9mGNFDc8
         RHJkT6zYzHLHDlZkzjsPSQUiTYZJc0uVefyyFHcQpCLdA9GrQO4uDj/B5rL7+cWGmCAZ
         ZSrm3I0jdfoyWXJjr+sCkjf9CfMYGPBBwZ+7P/jshQjh9v2/CE0h+yWXeKdNWg3RNi8c
         4Q1Q==
X-Forwarded-Encrypted: i=1; AL+hErFi81ivrTB5POJnwloFh7gifCnOOwA5wGQ2tjIDQ2Pl809D8DE2KGesLEOR902gOQIRF94=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWg3/eWXNRbFWbvee1d+zPvWjLXe83vk1CNUI5tGgmI7VSwsEc
	hMKCHcO9BzWuTdkGT66LCiXhokLkxal+x+QDbNfDwDJobcI2MPYQoGcwrIN2sLG3npTEsuAcHFP
	7GUIJTxVOgB0OcgSDvr1Zyy9Zj3HJu6G9AMSaij5ucYVxWTqRHn/C9Gs=
X-Gm-Gg: AZFdTZdH/1MORznBbgSVwJGW7pLZQCy6UucS/JsE+tAxjKswedoxM721bvQWrYE+FFk
	oIwL6IZZX9xnsx04e7Vdrb6I7f6+W03ptyhVU3x1an+l9C8XszWoK/29tokdLG1Bfy/Gdi7c7JP
	OdHD/lK29DMSbaf2zOmKX7zAhRN1xKV0w1iSTFgwe5VynRFIS5tZs3DwlF8Iv9ZtJGhucOK3QTf
	LOi9NC0HeNw4rjHMqKS45RRb1qt4pp865hZAtOcCVklkXXFSRGa+LSGtorxGWBCiK1RWa6bBER6
	9Xrmpo08tVQOmrmcwrJKtJiqCIfFlLpDGoJRqQdBpvDr82EQCNIOtdubfYRFy2W+JMAEmyXTwiQ
	Szi1ZJFdgSrP2aK016V2QL9VCLRvHTz2hBFwfu+fR3Xc/wQOaIeRoDgmch96gc8VTkUldkvYumB
	aHRykTR9jHOp8M8FXr
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164922405ad.4.1798455643651;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164921935ad.4.1798455643139;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
Received: from [10.204.100.88] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm150473055ad.74.2026.12.28.03.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:00:42 -0800 (PST)
Message-ID: <9b15c52b-d8cc-4717-ab7b-a8dbb2d91784@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:30:31 +0530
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
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel
 <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5AOCVXnC+bGc
 NPVta0OucDoo++RXIdl81QpVTHsk8JuKe4I76vCfUns634/pe+iQLKXLLKAVDvr7mSZgmDi5E6z
 msxjdwKHgAusXqtUwITb+oFYTLkb7+ZZXFDD9qMaLnYuQA5J3ZgPFncTRXXskGU/aWZ/OyEKv4c
 T9z4A5jlXenqiZpTI/BtgMo7pu1XEz8p3vfS4LR5Q7kSHyeCMTZNYWwko6mFc6IAnF95fczB52w
 0QddObTyYJfwBqyPR5PuKMmaJV5RP/PnqY9ux6sgYu+/EyN6332wwlcfNtY5nMJ4cFPLkYsi8qu
 wD7Dh75QuHPZLo6BIka1JzsF3wX7bse+VK+Y1l4kOOuef333waPDwZkQugWpzHw3padYib+eE2D
 fe0yvq8iqMSUiWz0Ak74A5oTC6SbZUXcyuRdk8LAJBFwoY/yJ2onCoGKT8Uzk/wsL7gsz0J4sYP
 ioQn/lKcy0wdrQ1euPQ==
X-Proofpoint-ORIG-GUID: yy6M2HDhcOmQJWud7Tg_OedlcHdDPg3V
X-Proofpoint-GUID: yy6M2HDhcOmQJWud7Tg_OedlcHdDPg3V
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b32415c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=0P34rZEz5xlu6CPbOlUA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXyL1hcsFWfGt+
 qXrkAF20G/3ecVngN4DWJVu3hz6ccNCQiY5guoW7+6DkKtHpEyvPjdk8RAs71SMcUkQ8ySVStBk
 aImlE/eq/bj98E2yXXsyPQ95E9R0z+g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280042

Hello Will,

On 11/20/2026 4:05 PM, Vikash Garodia wrote:
> Vikash Garodia (4):
>        iommu/dma: Keep reserved regions below the IOVA rbtree anchor
>        iommu: Use resource_size_t for reserved region length
>        iommu/of: Make OF_IOMMU depend on OF_ADDRESS
>        iommu/of: Add support for "iommu-ranges" on a device node
> 
>   drivers/iommu/Kconfig           |   2 +-
>   drivers/iommu/amd/iommu.c       |   2 +-
>   drivers/iommu/dma-iommu.c       |  32 ++++++-----
>   drivers/iommu/intel/iommu.c     |   2 +-
>   drivers/iommu/iommu.c           |   2 +-
>   drivers/iommu/of_iommu.c        | 115 ++++++++++++++++++++++++++++++++++++++--
>   drivers/iommu/virtio-iommu.c    |   2 +-
>   drivers/of/address.c            |   2 +-
>   drivers/vfio/vfio_iommu_type1.c |   2 +-
>   include/linux/iommu.h           |   4 +-
>   include/linux/of_address.h      |   2 +-
>   11 files changed, 140 insertions(+), 27 deletions(-)

I have addressed your review comments from v8 and posted v9. Could you 
please review and provide your comment/RB tag if good to go.

There are multiple media patch series which are waiting/blocked on this, 
and this has been there for a while now.

Regards,
Vikash
