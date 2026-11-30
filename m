Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019357;
	b=vohJzMQjlneI7Q972x+lmmhOG/5JyW2IAQtTK++lHaDsNlY//+hP6KgWwGURE1SxhVFe
	 gWvznt1Z0nJGAt+d9aoznezKEEH9ZAzMqyB8o8eifceZr6xN6MS5ncfgenHvf7LPGu+N+
	 NGU+zUZk6bs70sIOAlUzSWA5HRDMxhWDAa762RxaNfKqIju10bQLlWRkMA7jrHiKIXI/i
	 ANUy1hjKS+YpNnSzIXHNMMGl9yFJwmbCLv+qMqIImT8CIRSxAFu0lVDC/hngJuA2fFNvt
	 g2/Nu32M7Nw5URWGUBFQ3inxMPrAoB/iylhmdf31TWdUHTNXBdxhdXw+OzaQmb/ZJIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=af4bZLaQYOf4llb70zdhKPEtutvBgXSw1y+XeGnL93U=;
	b=sXCMUhanHHUPhBreWgd81cDqLoBIfCYwsI3mtaffRaCnqaNUOZLrFQkCQcRQsqNvK8TQ
	 o/nMgQgpnFMnd5zEHdUBavjnQUB4KH629VbT1LXiVGi4foMsuwCGbk4jqTRVir/qwXs/x
	 q6M7v9Cy+vYvHAL+oUBubsNNx6cyZEEYGJGEHxtOQVQYSIv17lFd1AkWqvuR2NzMDIhRO
	 RCeBWXdDQ1ZIPKlxuM+7ui5zh2u7q71EE5FrAp2EUsl8mYwmt040TThtDLz9WSTvznhwd
	 ZOMIkjviff85Nck9nZSnGG5lqSKNRh6HOL8+zilFlaULL7B9BGpGvMh4pPTO0Lt1hKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BTQ85Uuv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CKN2bvxP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E156F606A339
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 06:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E156F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BTQ85Uuv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CKN2bvxP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUcD1298866
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 06:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	af4bZLaQYOf4llb70zdhKPEtutvBgXSw1y+XeGnL93U=; b=BTQ85UuveSovF01G
	6zmwXOBtJiwUCDCvc4I2rQO1KrF5YCZyQ9dP9hArN2Zfo9JEH262hQffxI8o254m
	fVsnjJ1EOrXWWpZX8Mco5yECI7/Xye/SCpt4nodHNoG2mj/GC6zbjhXFI6GkazkW
	Il4WLZdQfaA9ljgFC3QzI0F9xoAi//x416lA2srcZGDfVT2aHs5KXxdYzeaC5SJ4
	gFatfJH2QmOqS/aAccy/iLuiuVNMhpvFx7ww8SpFH+TRv2ADtlta74FwpMNVpQ79
	0835ZOzVEWqaKDuqUc8zRIWN5DKF+13lO7tsYmSvLyIki7wO5RgJlxPMDdUDrJ2h
	FL3DWA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7cv5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 06:15:55 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so6454711eec.1
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 22:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796019355; x=1796624155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=af4bZLaQYOf4llb70zdhKPEtutvBgXSw1y+XeGnL93U=;
        b=CKN2bvxPx/Zsg9NfWXvXTbqie8eZ28hCgmfv7k7xVVw6Gegmf3LNeTFhSjEY6ga8AE
         p++tm0XDAcCLvCdG41fWvQd6X6QgTAEa55in3rYWuF63vN6SZgczOwhgiDyeZBMsyXwB
         CwEcKgqyaOu31J61ZrroR6qgWxjIOvHFaEXKqThzn5MV2Olk1jH2XQtfKwMDEuHsFYmm
         iBceVg66ih8OBHAWAkzQqI+83d9NCaCL/woK4xag8YRfjmrmPVPX21CQ4gxMNvnSvKuh
         KDgTNO/BwLSPDfXDh3gbNO9XyTKnEo76mOX4hv2mEb5oN7O4CHywgpTnC+8BSDR2Mhe7
         Ldjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019355; x=1796624155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=af4bZLaQYOf4llb70zdhKPEtutvBgXSw1y+XeGnL93U=;
        b=0OndkIepvvdMDuf96Zcug1x8dOD/fr8B8egEsfHaONod05BhOdJiE/sTAViHbPxd45
         nG8cVGJq7VD8OqQ8GGon5l0J274hN5Q3ECfWiUAP3qb0niHaXx1cFizJjXXcf/USka6J
         Ejt0B85ZMqn+VmgKDsLQ1LgfXnzTFMht54lWRyviRu4PqLZkR5eLJqndlg06hUHj2Wpw
         j5LIEC0F4X0MZJdgUwvdeE+BZi8/kG2ur28nkPfrh51Te9Wt50x19+hi35fvQvBEn24Q
         dFEg61vm6iWxKi2n2qfPC5NoEAhruvJpe8CFeSUfzpIYnzKVy6S/i+RJX0+h3jO2FFBo
         bEYQ==
X-Forwarded-Encrypted: i=1; AL+hErGbAt87dlDU98yT2tanFtxdhLUkL03s6mUPJD3Ise0h5vUqAugIDo55z6pjNeN532yayjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mQ6v6RFgtLDRvDdhAJ08WtcqgFxgRvLKjG6UGkcrvaP2eDS6j
	keZfIyHFLo1rBy+iMACZZ1I3TS8caT/dd95H1UZ5KYbpqHIMHDpSLI6M0yuU+lSshZsG+5y/Bax
	jI9ZV8eHHAgWLhVsk/aDlIu5vKM9zRWQ+Kh3/MGN+P9eGGksLzkoZRPA=
X-Gm-Gg: AZFdTZeIH0+RP37D9H5p9RIHemZZ2Uty1UVfpqS97jkBLcbgsZBF+hRuzW/aLC8DaUv
	2mIbqNE+fJaA6vs88C6pAzQNOkkB+tJb+4jNKYUBUu4YoEpt0d48gng916I28QYoIbbJGyQuolv
	pVrAH80h+becwXgXr7Zsnctc9JQm2ax9hzTvblw1+Q326w48va5zbb4BpnHluPr4MFsKXL88+te
	ZcuOENYtqNeDBjTD94ITlo+vAIRJUTK5fsjwPv38JZxG8KJI3Ydq763LE9h9vyTQ8gxW/u2KEiP
	8cQshj1zf7bznQQOWJ9eCnHe4AXq2LTr1MK5omv9/Wj24jLV5oM54rC8TirJ2PYqSTy2Iz6GTrB
	ERb0B8G2bbxSWf+n0mPmSeiutH8Ga5NOrDWKIFmhxCHtyHN1pUwC6MOPJXgiu7unLPhN1/krW8s
	sSNEclNQ==
X-Received: by 2002:a05:7301:a0b:b0:386:a416:6c91 with SMTP id 5a478bee46e88-386a4166fdemr26142996eec.20.1796019354513;
        Sun, 29 Nov 2026 22:15:54 -0800 (PST)
X-Received: by 2002:a05:7301:a0b:b0:386:a416:6c91 with SMTP id 5a478bee46e88-386a4166fdemr26142968eec.20.1796019354018;
        Sun, 29 Nov 2026 22:15:54 -0800 (PST)
Received: from [10.204.101.12] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm101251364eec.6.2026.11.29.22.15.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:15:53 -0800 (PST)
Message-ID: <83a84eb8-6f79-48b2-a1d9-7eed94e9f4c7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:45:44 +0530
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
Subject: Re: [PATCH 1/4] media: venus: use dma_iova_size() to check the
 reserved IOVA size
To: Bryan O'Donoghue <bod@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Honglei Huang
 <honghuan@amd.com>, prakash.gupta@oss.qualcomm.com,
        Alex Williamson <alex@shazbot.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, stable@vger.kernel.org
References: <20261127115849.2780625-1-m.szyprowski@samsung.com>
 <CGME20261127115859eucas1p1ae20b01eec39080daf19dbd71aba10e9@eucas1p1.samsung.com>
 <20261127115849.2780625-2-m.szyprowski@samsung.com>
 <nohVXMHveO5nQuD8sOn0QoENkIUC-GQzMCh8HTX6v2eezbtW6OM5gX5JwJ7_MSwfWj3bC4Zmfz1CrxTDKJeFGg==@protonmail.internalid>
 <20261127142912.GK114472@nvidia.com>
 <dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
 <20261127172626.GQ114472@nvidia.com>
 <jk8KC4TbYLfUJ3WnOhkB8TdJYegz6BL9hXHNDJ-BDxox8Z7CgeESIHpc_5o0pQXOtc1k7LyPXk0xM2kNM9YcrA==@protonmail.internalid>
 <0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
 <21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: uQepQ_vqY5PA2q4dgkEWIZuc2yNcJoq2
X-Proofpoint-GUID: uQepQ_vqY5PA2q4dgkEWIZuc2yNcJoq2
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d149b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ly1iAhnK1ZzXGD-xFiAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXw13un4ef+B4c
 VyPmUh9kbt+DP6kclTTZrhxl2+UBJxYuGm13Qgsx0j5H/ccaFLjVYBEU6oUJQLR/Ii+BvozngjQ
 vBq3YIOspZgG8ggfwdraRzcinflA12o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX0I05EASnRWMM
 1Z6BMqXeXPYrbUpxeXQhzljqkIgeWYdNxY3nO7mSAH7W7Lfe9IrchsdEn8tlyYoN+PUpvVA0Jr/
 IpBUshYKo7CDtI6c7dBLLvgifKXtaLpOKLDyybKWDmSliPKDMLflv5eDtHM1/G6G3EDSsli/NiK
 YfFSzgxzKqZoPw7tdqK0jU/b5a+BS6VFh7N/yje4lfOFPrZ6gY+IXnUeNz4wKNBZ4frOeYIeuVc
 RF0nmP4jhVxR7E8TGb1Z41EEpK6KnSDqUDopZOfl8OZ8KNVrW7E5fzV2ANU1mo1+ux7BHfFMzN6
 PwwsCXIw82qSxBiGpFRJjDG1nwyNiTv5X+/H1oWPtXu8hHzxm+Lpy6XH12kRlEcL1ubYXuHP+Df
 vqD6KXBQuEysYUAkn+A66utP5fdaGbRog2AcTsdNssdfuIrbmAHzJ1RIssdGdVb1crDx/0yEQrX
 TkAKI0NqZKz8+476f0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024


On 11/30/2026 6:40 AM, Bryan O'Donoghue wrote:
> On 29/11/2026 14:19, Vikash Garodia wrote:
>>
>> On 11/27/2026 10:56 PM, Jason Gunthorpe wrote:
>>> On Fri, Nov 27, 2026 at 05:21:35PM +0000, Bryan O'Donoghue wrote:
>>>> On 27/11/2026 14:29, Jason Gunthorpe wrote:
>>>>> On Fri, Nov 27, 2026 at 12:58:45PM +0100, Marek Szyprowski wrote:
>>>>>> The IOVA reservation code compares dma_iova_state::__size directly 
>>>>>> with
>>>>>> the requested chunk size. __size is internal to the DMA IOVA API 
>>>>>> and may
>>>>>> carry flags in its upper bits, so use the dma_iova_size() accessor
>>>>>> instead.
>>>>>
>>>>> WTF is this even doing?
>>>>>
>>>>>        Fix this by reserving the 0-600MB range, below the boundary the
>>>>>        non-pixel stream cannot address, using dma_iova_try_alloc() 
>>>>> so the
>>>>>        IOMMU-DMA core never hands that range out to a real DMA 
>>>>> mapping. This
>>>>>        reserves only IOVA space, it does not allocate any physical 
>>>>> memory.
>>>>>
>>>>> That isn't what this API is for, and it isn't how it even works! It is
>>>>> pure luck that the first call to it happens to take out the lower
>>>>> address space.
>>>>>
>>>>> We even had a long discussion about this driver and this need in
>>>>> another thread and this is the hack job you guys merged?
>>>>
>>>> Have to say I wasn't aware of an objection from you, I don't think I 
>>>> was on
>>>> that thread.
>>>
>>> Nobody ever shared this insane thing with us. Seriously, this isn't
>>> even remotely using these APIs for what they are for. Nobody thought
>>> "hey this seems like a creative use of APIs, lets ask someone" ?
>>>
>>
>> Sure, its a miss to add the maintainers of the file which defines the
>> api. Relying on b4 alone was not the right approach. Noted for any
>> future submissions.
>>
>>>> It would be possible to reserve this IOVA range in DT so given what 
>>>> you've
>>>> highlighted I think this and the Iris commit should be reverted and 
>>>> the DT
>>>> constraint implemented.
>>>
>>> That was the other thread, obviously using DT to describe a hardware
>>> issue is the correct choice. But there was some problem where they
>>> also wanted to split the SID space using DT and then the DT mechansim
>>> doesn't work because the whole thing becomes too hacky :\
>>>
>>
>> We discussed this earlier here[1] and concluded DT as the right place to
>> address this.
>> The DT approach is waiting for the series [2] to land, which should take
>> care of the reservation in a definite way.
>>
>> [1]
>> https://lore.kernel.org/all/c7b956a9-d3e8-4e18- 
>> b780-5d08f5cd2ca1@kernel.org/
>>
>> [2]
>> https://lore.kernel.org/all/20261120-add_iommu_ranges-v8-0- 
>> d90486973b73@oss.qualcomm.com/
> The other direction is to have venus and iris register their own IOMMU 
> domain and then the address allocator they will provide places the floor 
> at 600MB for the SID.
> 
> Jason, do you think this is the right approach ?
> 
> drivers/media/platform/nvidia/tegra-vde/
> 
>          vde->domain = iommu_paging_domain_alloc(dev);
>          if (IS_ERR(vde->domain)) {
>                  err = PTR_ERR(vde->domain);
>                  vde->domain = NULL;
>                  goto put_group;
>          }
> 
>          err = iova_cache_get();
>          if (err)
>                  goto free_domain;
> 
>          order = __ffs(vde->domain->pgsize_bitmap);
>          init_iova_domain(&vde->iova, 1UL << order, 0);
> 
>          err = iommu_attach_group(vde->domain, vde->group);
>          if (err)
>                  goto put_iova;
> 
>          /*
>           * We're using some static addresses that are not accessible by 
> VDE
>           * to trap invalid memory accesses.
>           */
>          shift = iova_shift(&vde->iova);
>          iova = reserve_iova(&vde->iova, 0x60000000 >> shift,
>                              0x70000000 >> shift);
>          if (!iova) {
>                  err = -ENOMEM;
>                  goto detach_group;
>          }
> 
> Vikash I can prototype this up it, reverting Vishnu's patch will bring 
> back the reset and the upstream code now relies on dodgy behaviours. 
> If iommu-ranges lands, we can go back to using the default IOMMU domain and 
> drop rolling our own allocations.

What's holding up the iommu-ranges patches? They've been pending for a 
while, and we’re waiting for maintainers to confirm whether they’re 
ready to apply or have any further suggestions..

> 
> ---
> bod

