Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961973;
	b=GXnkejL4Dy5jvY/8vnPwLRUAGwstH9Me5U61DvGCXDaC9Q+KW39jAWzur574NvBoyNIA
	 6rgiQurnoSHFB60kfKymvsqcq61Hl0okUH+lsjbKiPJR8sMWWzeYeAAVmWVMAs91E8wPU
	 fe8z6SLk2cLgZZ1u14hpOm51Y9HcD6tmF9Z6jOynhkhAiqSfM/VxKfby1DkXFGTg3Pp2k
	 /gCBzPfk+LDQwtwvkgCqHgJa4OVJbIYzmJhBgReiMjNTGcVd2p8cUgJfmLMpUoOE1J+64
	 6Rm5fsT1BuL3rvEgvVF433Kodw0iSiLnYVbncXL1kDrYRwEjvZn2LnPsXa4aTzVnCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CQDN2m2viyr7Zk3bM4cZYf1mtDU/IvEib8U7xkza+K8=;
	b=cDitsc3x86VyuxLuznq1axE7fNJ5F0XygXdWpLpbiOWUb69F8gflKGEGjuR9SYSXF+y+
	 nCUsFCXcfjAzW6ZV1oiGkt/6buH/uU8qvQh94roeWQAhNikxZtHqZyxdDihPUYZA5lf8t
	 IrzpSQbuKe8RlExtI1SvPdFE3TDwo7rWwXQCdP8XA2KkoGhfYslZCEbFbTQJAkwvKZ6Mq
	 GiL0YHOco2+k7X0dSO3RxpHUy0H1VY6xIhI6q2K1E3paN/6kTZDPnwAcQ1zO4PvS5w9Oa
	 YfF0YqubHg/ew1qrnbAUNSbjneVyk0i97vd5CCbciwCMIq+dj7zVTt2M1z8hBYQPIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcK1aDJd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUomptq7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945F9606A325
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 14:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945F9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcK1aDJd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUomptq7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALeXr3907818
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 14:19:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CQDN2m2viyr7Zk3bM4cZYf1mtDU/IvEib8U7xkza+K8=; b=TcK1aDJdqWLEeW+3
	68cdt2bEwpyUk5uC19Sn/pDu3kKF3h/5GsMHieffg3bHlOS8PSkBGnTAPhOy+Asn
	RLtVRSvy746FoWpqEZGI86BawN9qGYbU4LH6CyrBbVLF98mFuHt+pN+noDlV6qD6
	6TfOeVdfeDlZ3MjPq0qzSJkwVn97IscdcsHj8jc0iXiZnrKkgT+ejs3OE6y5Wgvv
	yzXrS4H92eFsng/Bi0Viz8SsFLnTL1BFUGiCmoNuFGZlAKidpjnHzTutOEYvyhmL
	arW/lSHmcNjROn1LzipojTmZz5e64G+CXYpex6OgGynTCMt+nvHWf6kkLgZVDXuR
	lZ7F4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwsuaeu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 14:19:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so14039702eec.1
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 06:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961971; x=1796566771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQDN2m2viyr7Zk3bM4cZYf1mtDU/IvEib8U7xkza+K8=;
        b=PUomptq7wDd4/R3rxl7laHSxdtZivlhlFPTxAF5Q797rGqZSaazZ2dbpgU4lwqzESV
         jHch1BE4Y2FczwR1cfH2xfn9LXaKvk47w5GUAS2E02+me/oDoOxocSr2lpdbfjYBSnI9
         yPR5TkSuwI1uoRp3hyfv9CXOxmLjeXdc/RakTrmzoraIhkwI8bwDTO9EkTu0IYfK8vmg
         puIVLiApSe2BQy8FxPwJKnhcS/ZAvTeVOpPkdGznD5TZUe9KBOr1lq1/BrdosAxNiPzb
         EyMefYzxLhAix4RT4CYcURMPhFVdvjiaYgQAEX8qLw9kMplsZDqljpKdKjfj71yGIh74
         E4UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961971; x=1796566771;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQDN2m2viyr7Zk3bM4cZYf1mtDU/IvEib8U7xkza+K8=;
        b=pTmqKK3kO3LF0U5nSQ1swLW/1QXeWrm3/Psiw2+DjgmgQudfjXEEND5qXLQ8Ub0Wtj
         UKQs344bJJncdrHVe1vXCdd6JaYGwd79teYXS4fd3DG/8ryFka+TN78i1xQzro/WC69h
         /xGqit/BPJghoocjMzrEwV9dKp0shLVy+fxGIgKSzSe2arVqBHM7gYGfa83pQoPr5Kp8
         /bxTl5PYQSDY4/F5JF2RNzmRa5uoN2x4gsEP6rEVbBgx2oPrubQiT21+Xc5jA1WUqDVM
         PGCuN3fg0pj06BnOXlMTICvtk4WEaJS/JpCtK9Xmy+GKfrCsWHqY2SohEtLag6MWNK+6
         hVNg==
X-Forwarded-Encrypted: i=1; AL+hErEV9UPc4mgaNaCVJ6UOpe9mYZk1DQMw8cW5eQVIC7ROR/3uzBqKj0YVrDUmhOvCD8sCjVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SdGgdlM0Swh25cQbWpj8SQ+3F1tq4QF6PP0L8Ku5C7WM9LoxI
	lIo/w06RTTAYAP0ndTgYNBX7uYNLOD7IfiKdsIKQQ7DkBKhcawkcqN2nquVpqtqhvnV0F25JAvp
	HX24l8frVNIN4pTKTmXsb9if8BV3c4QYU5UYBwgBvT8/EEPZloJkjAVs=
X-Gm-Gg: AZFdTZf/dZsGyzV8NLVonvAV0dfM4PLA0dU7KZsUPoKCWeweVbxmWECRBoSxKIwqDWl
	LOrRt+ufIMz3qt8GPBE1SlZuj6Gg+IqKfzdnFx4bKkiDMYH6AkRu7G/PSfEss2ZDRZyt5Muqlks
	OM8Y3toT00KmAqeyjCubR86hDjAGjf5RGf1x4z+Xj52OZLpSdAtFR5plC7COdcXIZe28A5Is+sA
	xVabeXg3gaxrhjZ0eqBprG9yuKZqSsQQAxYrS/1AHjHphqqZyIrNycMkVRSG7nk31yWH4zbH6xe
	6KiJtLFshIl5RByErdn4jc86m8sRcGm6GJe/fVjGFDdE4+P1K6LxaJDr9ntLHwQZxKv7iHp1BZQ
	o2lehy65HY0hgzdrx6nFtdRG1hDLrHlfmRu5hsCKu3fC9fRHhUy1/iyC+eK6E1q04Gw8iZ9S88R
	bK3yUrjG4=
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr26930268eec.37.1795961971109;
        Sun, 29 Nov 2026 06:19:31 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr26930211eec.37.1795961970165;
        Sun, 29 Nov 2026 06:19:30 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm102466079eec.26.2026.11.29.06.19.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:19:29 -0800 (PST)
Message-ID: <0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:49:20 +0530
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
To: Jason Gunthorpe <jgg@nvidia.com>, Bryan O'Donoghue <bod@kernel.org>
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
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261127172626.GQ114472@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX6GUvd+vq/d3y
 Phkx6KrrhO9q7RhL8QrH9JoVS6Db8fR8UMP0ploAQbTojt370MfPTS1LdAJN961BltSaankECRu
 P1MYMIFE+L7OUoVJjEyuM2rKdTRewAUL9ZN3eLty4U0JH5GtH2nUhKX2rOYRsUn4JePAQDEczqH
 68TRDUrNKgp4k2+qIL8xAOgLjzZf1Noqw9XM7dwe0BcTt3xqNUPlhn86NYygRWgE/z2dq4I/oMz
 3PTZnlkr5+b9H66l1mdA6ZvNRlUJroVudDA16m3AjUu970kwF5RQC9R5pl1ZXthLFJg/JID3HcZ
 0Mq2u8NyjJJINiHWhshizEnCZPORt/FOZdLk3522mSpgPLgz2HxBzOMrmFU5R1CWuFqQIPQOplN
 j1AcoHaHzvDQDMtPfddhj6MxPZWq4U797l9ywTCWoi8qYLNvxhhLiAcjvnSBQkQrNC8c/hqsuqU
 Kdj3aVZYVNNms2SPmzg==
X-Proofpoint-GUID: 8E2rDpmVC0XM3WdjK49vJfQgNBY-ngyA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfXwfYy3ldBu4Hu
 W3BWIFYN01ZdALNkI7/BTTIAgiYJOXA+n/FJjtS8h5gjjkkOYSNkG8dzhcnsfr/HuMvSIFZcZ5B
 Xb/5n5XCI7mBgTaqxzKuuxs2T6QwBLk=
X-Proofpoint-ORIG-GUID: 8E2rDpmVC0XM3WdjK49vJfQgNBY-ngyA
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0c3473 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=47BFAQx4unGWZVW6scUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290056


On 11/27/2026 10:56 PM, Jason Gunthorpe wrote:
> On Fri, Nov 27, 2026 at 05:21:35PM +0000, Bryan O'Donoghue wrote:
>> On 27/11/2026 14:29, Jason Gunthorpe wrote:
>>> On Fri, Nov 27, 2026 at 12:58:45PM +0100, Marek Szyprowski wrote:
>>>> The IOVA reservation code compares dma_iova_state::__size directly with
>>>> the requested chunk size. __size is internal to the DMA IOVA API and may
>>>> carry flags in its upper bits, so use the dma_iova_size() accessor
>>>> instead.
>>>
>>> WTF is this even doing?
>>>
>>>       Fix this by reserving the 0-600MB range, below the boundary the
>>>       non-pixel stream cannot address, using dma_iova_try_alloc() so the
>>>       IOMMU-DMA core never hands that range out to a real DMA mapping. This
>>>       reserves only IOVA space, it does not allocate any physical memory.
>>>
>>> That isn't what this API is for, and it isn't how it even works! It is
>>> pure luck that the first call to it happens to take out the lower
>>> address space.
>>>
>>> We even had a long discussion about this driver and this need in
>>> another thread and this is the hack job you guys merged?
>>
>> Have to say I wasn't aware of an objection from you, I don't think I was on
>> that thread.
> 
> Nobody ever shared this insane thing with us. Seriously, this isn't
> even remotely using these APIs for what they are for. Nobody thought
> "hey this seems like a creative use of APIs, lets ask someone" ?
> 

Sure, its a miss to add the maintainers of the file which defines the 
api. Relying on b4 alone was not the right approach. Noted for any 
future submissions.

>> It would be possible to reserve this IOVA range in DT so given what you've
>> highlighted I think this and the Iris commit should be reverted and the DT
>> constraint implemented.
> 
> That was the other thread, obviously using DT to describe a hardware
> issue is the correct choice. But there was some problem where they
> also wanted to split the SID space using DT and then the DT mechansim
> doesn't work because the whole thing becomes too hacky :\
> 

We discussed this earlier here[1] and concluded DT as the right place to 
address this.
The DT approach is waiting for the series [2] to land, which should take 
care of the reservation in a definite way.

[1] 
https://lore.kernel.org/all/c7b956a9-d3e8-4e18-b780-5d08f5cd2ca1@kernel.org/

[2] 
https://lore.kernel.org/all/20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com/

Regards,
Vikash

> Jason

