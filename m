Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935207;
	b=b4zOoIe7NNwlmXHKmd87RfKrBLpkZSord9YznLCWJT3mtgKFDFxwcvDPYqXM9s3ILnLQ
	 2IsOOZEPYvVLqVndJJLDhJIlTj/5QqzYt2Aex2eumsEGE2vbZBJsPRVo/LdJEQXUK1ut9
	 1APXfgO9IIdCC5n9cMF7C3ENxrv+vmZl6Iqq3OD51b4tKvLE08cr0qczU44bWgb8qHnny
	 6rdu9ES5zH2c9S52Lz3LRiAwL28QS1h+kMtd0i/yP8J6SenCwilWjeHl7WSkHo2DKVQ1o
	 vBIPqkKXzJdUyLSxD8s4dhRhQxiNOJM7t0ytx9oSN9PBup5GdzEMARbCVQgm8zTEUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
	b=rOWtjt9P0t3/hvvHMU0Mhb4t4GeZvemmM4xbTfytos+ZGXbttc+7jyKd35O4latfEz0s
	 1Pt8OuRaWJLjmNP/eTEowWtCrOS6GB6oTAWAV4ekJLbUY/u70yKpDgwEoQdjt8umRrw/H
	 JvQor8yYJ1cSmzWUOR2sDe0+sCmsXn+VwNUoRQucN0txjTk6GE2Tjm9HxHI2FINGTQgRE
	 KT6ovye2prliCzTc8kaPvHzjL0lDdVpULxr7/NgoLpzaKRmMI2+vLad1XKOD/ADDvlBxz
	 GjAAQuB2sNeHLXd8+NNQjsqCNgmiOvbM4gRS27q9AaydaaArHykFNazWN3JzzYG0OSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqbELwPm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE886606A686
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 10:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE886606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqbELwPm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BBsQ3962751
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 10:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=; b=Jz2Qx31NlmXuz1Ho
	OoSmVJFRJskmXKghERJZ54wEVGq0ugIW0tshCU2rgBVsdd+wFuXE+EPZeRSsT0wh
	VSp/mU7Sf18wvK+a8ri6h7WkjqtyyuHNVGflgAF1+aKwDvOYIwdVQ5a+vlxa/buQ
	bA4zeEzzsevjxhJvqRSeBnjnxzyQm+K2hbPkdXv7WxxiwevuXjjx7NGQswwdOU1e
	yz53ADMQMiO8tp9uG1mA8sEZ1frd5Dk0wdWbJt16ZeK7cY3LjBK3ktwh1t8TLmuS
	hxKZFvk5mCABZkHp/pRypUuxQOawwnTQR4C4NqNTLJrdprw2p3WPoSRPawie1C3G
	4R8okg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tgup5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 10:26:45 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f596583959so6633615ad.2
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797935205; x=1798540005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=gqbELwPmVPWIblscE79JkOhov7lm+Mx9RWm/hhGqOuvTSrGQWxI6kPXlcG7zLMe0Q9
         DoeclKBg9nXu6RyL2D0/bSAeWCAzWOPHF41kARlYacH4G1rSfQfoZ5mpnNhSIkNLBan4
         Q3vb93yqpevMCy4nm1gq+TAfbPC9y7KYmNOvs6eoeQEVHiJmkncMQIcYdT7cUNWxTadk
         Etb44m1E5CBtS6rqr67ni8kY3OeMULCh+tGELHObPxVZeo0t37+kF7Cv3069STtRADUs
         5q5uOJALaZYX1zZ13b79cE8nxkapGYLrFcOoAcR7etpeR4pq3ignj5tbGs2/pVhruyeF
         k55A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935205; x=1798540005;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=QtWkZMTjtzei9ghKzUyiz+/2eCJ/KH/QE/7fcCPvBjxkF9iqhvhgP1yuGOL8TrLv8e
         GB0QoFoQY7MQHhuwlxIx3Ea1hipBuXcxTj29WomyhFJ24bfjbO/d0Xlpe3rPAOX9eapQ
         l8GKie4imvwrlqbRkmpEg8h2O4iU1g1GIPwv3IGd7sCHQoFIOrQLZ5HnIY6Hl1ZtMKwt
         RAWT+fv4sayUfL4rpuCXRfr22N5wVZvmZO5mvhe6d+VCuAR7flUaBGDpF3N/IR9ou6VU
         Xz/5gLcVTKbYWWqAVVzPBkeko1ctKMk7YscG+c7c1IFkJL+/bjL8aCK4jFiMD/AW69Zq
         kcgQ==
X-Forwarded-Encrypted: i=1; AL+hErESFKzTCNBiM/ErOyOeGCT6i8Kbwlk+vLOLRUHh73rECUtf+jBsCkpsHQ5zjP7Pq9PwgYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvN9rqQ84Enm8rT1EGimuBQm8aWe6y3Mz9sBcVv/mwVMrz2TLH
	s771FrFDV1I9Jy1jWoR+c7saWUgnBSNE7yqSwIoz+5G2iGEdbYxBVp4v+e6RmU82XsqPIIkMpJy
	RVEHSIqaHl2zizr7YTSUpwq6N/W5LMclZkprHxg5Hv3SF04sNn7o1lpQ=
X-Gm-Gg: AZFdTZcrufNFSGVAtiY2PH0kZMlwlrCZI3XT4RbBg3+tM+nT4dEWJg7PqRR5lBy3Thd
	ZHObUhLLzTdvMhn9RYvgWsDvnvqiu4bB1KjQT18ZMgzrnfjI5q7ggrKJffGCGKKTLmlp9hgnfoC
	2aJuV4hxl/aQ0feiwCb2QJQgTi8Qy3RNb2JzRMhs9r8+//bUOHuTvThBR2T+ZtGqzn1caFaY2mp
	B9hDuEjweeLq8T1yS3+tIiuc+/wRT7yoKVLss5lijXcd4vt9ErBWBO49/dK5ERzgQgYkR/v66RO
	L/at49qcK8MU9fdXJoLmBOVFgnQWYcw6f0PgeYvVOgKzONKZIqf85YXKlrUbwHxtfe7v/TcgH20
	qW1U3h12JMcFKfoCvYEhsBEelc8vMUUcBAXgebzpFhmtwU7HpOVPZWkB1Ol0UI2PrH/wM+Xhazc
	wQ5/LlHTAFt2u4uOxBCoA=
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728835ad.57.1797935205275;
        Tue, 22 Dec 2026 02:26:45 -0800 (PST)
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728625ad.57.1797935204776;
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Received: from [192.168.29.252] ([49.37.100.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm66654615ad.55.2026.12.22.02.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Message-ID: <b13e28a9-5b10-484e-8dbc-826dae7cd09e@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 15:56:32 +0530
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
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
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
        Kohei Enju <enju.kohei@fujitsu.com>,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>,
        lokanadha.r@oss.qualcomm.com
References: <20261216161749.161009-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX7uifDIaCTPDu
 Zk/+G1os0U39eLLFDP7+FpTZNxIp9jQmVTwR5wZmtql7HSDuFDl/ZK2f6drjbU/CcaqkL9Ku+a+
 5IqgnmHWQaMkNY8w0smAdBqHl3eCu8c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX9hSySEPuXCyV
 m268V+XgpIG5TTQ01+KL/iaF1GgwBfc60jn4gccxkvCpASbe/PMT6LD/Ybb8Nkx99TvhLWhwB+d
 BUpYB2p+fFPpx/RbcFYX4QX9goSh05NLDNrClhrKB11FE86ps8sdvO1EB0zMXcstDrCWKHVT3oi
 /J3cPzNahCAcgIbU99yy6Tuab1Yn0ydRDUgj6ck5z6GTFFnZvQRPvjITuacOyyxtJ6oYtzIknB1
 s0NW9k/yi/sAPFKbRXMz/2OAIZ/UV8CMP1SgZPtlZw2XJPtwLtUJq/u3J5VI8kibZ4B/+5DRtOi
 Lld2SVyEOgEgL2v1grDYojK1Z4ACZ/N2NdZgqlJ4e2+/EtUFSXHxJwbZPIW7l5WgKmByVT4+yT3
 Yx6Dym3NY1m5u/mpYnJhnn4DgRDqlKOvGpMh0VtLlXyFozAR0Sn4TW/AqvRiv4GJHwhAO+JzpeD
 z96PSbQmL1uDrY7+HEg==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a5066 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Cmwc0JzzMSWl/HcFgLb0WQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=MBirfsQ9oNs_yyUvCO0A:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: KasSmdSsX5PpzjEzmTkC9_HsegM9Rb4w
X-Proofpoint-ORIG-GUID: KasSmdSsX5PpzjEzmTkC9_HsegM9Rb4w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220025


Hi Steven,

On 16-12-2026 21:47, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Because of the changes to the teardown paths I
> haven't kept the Tested-by tags and I'd appreciate it if you could double
> check everything still works.
> 
> The first patch is new and rejects unexpected stage-2 access-flag faults
> for both pKVM and CCA Realms. The remaining patches introduce internal
> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
> RTT mapping and invalidation helpers.  Realm memslots are restricted to
> the lower half of the IPA space because the protected and shared halves
> alias each other. The final patch connects the helpers to KVM's stage-2
> MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.
[snip]

We tested the v8 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.

[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v8/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag: cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
