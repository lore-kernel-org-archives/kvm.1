Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616179;
	b=rVTaD8nifTc8cVd52atgiNgOIFKuZkkFJ9yk2yXmt42i/ZSZvEA7rTaOhDTzBtgsAUR3
	 KkJ9ZFdiIiAJFl1LiLHsa/RNMs9ayODiVg+m2mzMywfWKHcAlm0oZu0114kV4xNk8NxZF
	 PfrqDaSJeV4Ss0gV/c2fjnET20zCJsBtx+0o5MiHT/DXeX8ecLWjFcnH1vFCJH5xLzNBF
	 BvFpXdyJwot/0dWApiczzk3/PALJUIniv7mCOPxJF9nlAKo15UlYVpLsgm/wL57V6448a
	 YD+29mmF2Wiz+v9y4P/wHpJ1fbvwg8CFwmtSpezpeX6M7UuF+AqzQslKy7gtcXIiIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=yqUXiTZi8G7Jn7+JlPFklzy/UrPvr3Ohbk5LvIdKaa06IAxCKBqYMwiUxZJDLa8bCeyb
	 tE8ET2T6RcxgUn9OXOB5uADIVgTqhwrxYPcKbs5Cpgls/FUKQkEj0hZ3dZJjchppyo5GK
	 nhMkI5hTYAmDGF45VZwk5u8eDbill2g2A0XmhQN6uHaaWp+axbM12NkZW2A2P12Qtq5Po
	 znXK8kvFi92L7B+1BfmoMgp24L8DNtLFl0YXd+kBfoJV0lynYiNAXWIBtENv8mC1KDY45
	 5fBlZCy46vlGWdl+piAvcXqfSOHIuCOeKh4K90zN5cppieLvVYfXGeGS9gqwX9Xfiiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9FF606A33C
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9FF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtwqC4041170
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbaqb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a489564e1so2300350eec.0
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=LbotukvEY5g8Xfg+l1ufeMzLVLtVji/H2swPBwWpzrmslQqGEo4OkUfG4BYrIuX1yL
         daVnq6n48KhK9rU3avQYXTejXLNPUD3q0QLYCHu2t19n8RmHu5uWN4u9UgQMPUyMDSdA
         er759FAhCJ8JRvSV3JqQ6jG9W9PgPY6S2ALrWO1PbUOA9f6aDAry2ewLsQAkJadfvnIe
         iGqxu9g27yXdnpwULIA+JgaBH9QxWWZ0WmL7kIIpv7gkrJTloWHS2yPYF/VACOPZPpUX
         y2CgSpqZhvQKrYn6jyuTUcSkXzMntXYn+nfogIdhqO7nnTOJVHZR2P0RoTbAMQYZVGMc
         iSVg==
X-Forwarded-Encrypted: i=1; AL+hErHNpoTkrLtpCAO0aJUDJaP6WY/aVcA3jHc/31ZyTOclGnGnrxsX3Lo/QsCcgF1UznLvXpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHelz2doD0J5lKs0qm2Jr8wAHneqBz6uNuRLbMCreh/QzN7aSDl
	dE69ZQxRguoUMamv1MqG/hfBMhyl65kK/sA4QMoY/A7CVzD17fBG6cfRQtnRv2HtfUnYfPiyngS
	zjWECvu9QWpAwOTUz7reDHf3TiqKzBbuvXY8FuXHvtmp/5XVWjUA3Xgc=
X-Gm-Gg: AZFdTZdOJYCa6j8hrt3Z4NxEwkhNbfzXMF33mGgEiXzTHVzQhHSAZHi3XVOfAwjiYfG
	1NLGHMZapLtcskL9kkPWeyFRiiLsVo3+SekJ76Ekxb8SDO+sFQbpYZK75sBn9ZONfk6PuXzVUmW
	kExCgqPIh+aRqoxpw5p2NyFUv3etETdkro7JigQZmVdXMUCKZXN2zpl8Y4Zr6UkXmm/DNpy6ZXj
	9hMXhoS+HN9QqDhlbmN32o/DL2XcwEsJjYEh5F7Rer/U97LuoF0Odx3RqUw5fMuMr7CrPi+tZft
	nKDRF9Xl+PzZUKtUyUtozvP+u4vz6M+/RjcwXw0Qz1oPrF41+zMw1fM7dFTRScCYm69m36iY/F2
	lXpKUlMCroT+zkXJ+LHTEAG6I9TxfZB6kQ19k28MohFg+7SCy290Q14t8A6KCWTWze0B+ooLU6r
	xbMinK0iSn6zzoC4I4BFJA8wr81Dc7dp/YzA==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010658eec.28.1797616175939;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -LX4HUS5mQvtf0JDY6T213QXejU9gvIq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX/i1lFMNrAsB5
 4gdPRV9UyN3T6Fm/JicBT2R/NGhFZ0159wIVADQf35pKa5QtriyrpDzOdFMVRznRL2rSNeH0ps5
 QvI/NhJAPFJugRfSThKxsMD+32CTebE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX2d06QDy1Zuhz
 tcRH9+CekhdTQseNZvqk5hnjw8f+vU81PV9RU7HaKEic4sCJqTdQfVfD6Do72UFLZoLn3H9LDJM
 TqZZ2XqAt9rCedCKYKhD4NCRh9Lh6YLMNbdmiAtn4+pYr9dW+JXJ+nBXaAVzwp/U/f6Eqo9bS3P
 rHiEhi6gm7w0cT4GVOmp161BxcEgSr0s+ozl9Bw4CVZBdyGuTcpbFoiiXjMQQh3Tpnc5UsyqQjq
 schdvHNWyyJEHYcfpuPH+MVqy424Zi5DZnj5AUCXP2Tx99qCF6Ji8wkGPEvEvRMucjyUcl/uYxb
 HuA9B7wZi6NyKJ7yy9DGWqcWClbFAB5gLO05YNK9h8+MM+NPM0QMNMsPvp4FLNWp6UoqLKS7/vn
 rkP+mkzxXYj4dx8qpzc71zdpUGduGeNs9Ra4Qqho5azBArrMaZS2HhxinW+WVVWqLlvmsI0vNRC
 +szzucOBOPCdXKAIIYg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: -LX4HUS5mQvtf0JDY6T213QXejU9gvIq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1011 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


