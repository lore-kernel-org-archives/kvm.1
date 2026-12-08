Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727511;
	b=CHbNkyK30WR8qAm81ly3V3r/P/I5TBxEsLZhGwo3kjLzpFm0Fqz4cjMLlALDUlh3IoPD
	 HQYgwHlopTASFH9MPeCrxrmJ0n4+XnkGd7ZezwUiIyk30Au0pcFVfv5nAYA/gB2VKrv8l
	 qQDgNHkQRNR3i+4rn79KtqxwtpAmViUmp+IYMGbrts+ma5hm09KEKGpGcvY3ZZevOpWme
	 qtyYZCHuA/F6r+G+taVXSnFUhPEOjIsdPtFg3dDag4dimYrzBh1BhRI4UijWvk+9fKNIS
	 4C1HvfF7BWNC9CdPSh9coawnOOTpMZUJEbQI8lva3XIFeqi0ga2VhNMROyxprlQzF0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
	b=yZuzqb6ZzdLG38ZAwMk3uvVkV7hks0zSAKPTd4fmnwmqICs4VjttyImZHVwzWaFhuqdt
	 jqy2RcDezEk5PwM3CX8KPb9ReBrZZ7tpFSHU/Ctq8lWRMCm+dWSRGxIr8PWTlmwfJ75zT
	 cydlPtxOyn30PzktAraRwJ/3z3G8HCNousF4qMxvzU8bUhpmu5xioNM653e9RiL3sqZgQ
	 /44k9kidczArzFFiJuRQHPJ6NNEMQy11wM7/U5GVZNLK8RIBbJ3YbScHi8cEPnVNBqsVT
	 qa7SIQukO7nfcv+GQ8mCyFPPpPKfPG2hpykUfTqHhaGeUOM6M520muaGdGettgfvfOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Gi/Omf/P";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buT1oYdN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24648606A33C
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 10:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24648606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gi/Omf/P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buT1oYdN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8A9WNn1189264
	for <kvm@vger.kernel.org>; Tue, 8 Dec 2026 10:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=; b=Gi/Omf/P/sW++81D
	+L6zv+4RCrnknassgENJMK3S6DbSGV3tbBfPsXr470mpnwiz8nRMNK9R0feXumVQ
	+djWCB47JGjNORshwBG6GN6KnsZyhl2XdkU7f7JYmL1pqilLJ0+ltS+QsrdKxrrv
	s5s2mmWfNpeMG6JdiNB95HRP2D/kLSp6cHYI3P+sp5yGbOFZJoTY1pUKkcwtxmeL
	y4MuKSAu2s8+dpfwSgma8IICo0VEodPnWY34slHBrOgS+PY5p+/780PQh7IC/mFl
	zjuRwAK61FDFQNv6ykoEsgAN3pcOzbvE8shQBSILrHBYtk685Nc5fAFh+JwnyIds
	Y7Ucsw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea98pc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 10:58:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so839734a91.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727509; x=1797332309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
        b=buT1oYdNoG6P3A7dD5/z/yFV79QajAE4WtOhPGyVHlvNPVmg8WmzQQyH9E71P/t6ZC
         deSf3zfsrKePGs4VI/+TFIrefkH5rgHLSgQnYJ44rsm5dOA9Gw4lx2/mW5byo7jitads
         oL/LikdAoTm/T3anuQryyx6FeyPrd8udGwFO1fHoEZAM13q+BKN2x3OVHBB+61wn5JWV
         kMHnh5G/VUn9P3aiTq28R/KiV/UwZY6r18DQJRInZe/BWXsAWSOtiHMDvfKUAoJnLi2J
         dKqy0aZvU3VdtkHHKh/RgKWbubotM84B2HwIiE14JXlpOPDBCWAF+mrybNgIiXdf2tds
         43jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727509; x=1797332309;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
        b=jmOZiYrBLJb1YWpVqIJFmXKQhlEG524v9f9WtZJt8rtAeYKdGdxgzpfYW0iiD/s2co
         8Sv+e5CVggXgfA/KmD7MBQ6jrbGxLQRLDwP2GOjKQZ3saDORgINJ7k73lbrJg9D45Vw7
         OurEZgg7Z/efaUf4OLwby3guE3p4qG3Laefaxz+ZGwb7d/pbN16fxWCEVmRhs88d0avg
         JYDPNapATrQfmsLYYmuw7y6HhHSPMyh26uY8Mg00j+zLkiXS10pb68JDoI5NV0DjCoMP
         XZXjNCCD8XYDDMOhyoIFunmLDt7IkYsOyXtoOL1RpuJltf+1ssfovQ6VteO1enHAxled
         xZYg==
X-Forwarded-Encrypted: i=1; AL+hErGRVRXSEj4aITmNaaVdC38o9cwZ271drKE+/auX0IxW+juEvKBE9lOy0e7WW1sPOhyPphA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN0jYZ8aN3r9rAetvAr+2ZYiGLrle1fjBMjk6r4sMw44ylmqiT
	3FdShXbDh4uqlvo5l+nT7eDHyFQo1/5YF9a2elrqDHZkpyLdhtGPeULn/eyaJANO1OqNDDhaWap
	KDoqFT5+50U9mSZGGNkA3zsMM1pHBJmKKvfMlDzkVIYBtyefKBKITgpk=
X-Gm-Gg: AZFdTZcA7SoRcJJKPQPHXpygO5vezFNOG4bA0ICPfT0fMLJyTx8wGBjQEtBv1ti1xrW
	iB6E4f8mqATrXIQnyoIWzwRMtl40kkeYe1PcIv9UEw5d96+/NSAJYDOLVoHxO8koL/kSYVosjN4
	V8OrIcN3pEgPco2p4rTMZgnDsMNT3QPL5btgWl9VnjJ0bcndR73wZPvbAnaG5KCdro1lkUvRhTn
	OFne+ay+18QO+8XgDQdVL8GfU4CJ1Jku5SQq1lZ7ltgWnWS4jQ3O3EtgP8UdvsuzXxUbnQ3cCDh
	2Mw5U1tnNpNTboEnXoZUVJsas6lIHhYwM0OpCbRLnSSaTfb7Ug+AuhcC/m9wt4V3XgQTAqLfIZE
	ytul0jkMZgLCbe1wdImvKOhp8ptzSh4sjsYlYJ6OrAOSoV8uw48gsNdRE2hMmFNEx39mfiqEOLM
	Xgek6VxsPDb+GJADRaxN2uRbDHfz2Cn1A7tUQqbyfLhFDWLO9udyOdm4W5aLdfdHre1mHH
X-Received: by 2002:a17:90b:1652:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b5e054f79emr10689150a91.7.1796727508752;
        Tue, 08 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b5e054f79emr10689132a91.7.1796727508258;
        Tue, 08 Dec 2026 02:58:28 -0800 (PST)
Received: from [10.79.116.171] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd047b1sm3831768a91.2.2026.12.08.02.58.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <5b839140-8a56-409d-a418-1cc03656d2a6@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:28:19 +0530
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
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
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
        Kohei Enju <enju.kohei@fujitsu.com>, lokanadha.r@oss.qualcomm.com,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX48xvU0MbXKTa
 D52ph6uLaUv2yZErp4QkLGNTYarpaLeNDBtTZnrR2sB0c2wRs+3nD5uiH5z779lUqpBDJlfkobX
 V3zmtyl1UH1+h28UT+D7AAkSyIglxZsz6874ylImx6dYh5l/Fhg4kp4YhukHs15AyFkAEQLTGO2
 WcpocrOKoy+jLtNs+H1g5qmUDSbTpJX4lEbxEqATLdGPRg+1m5SskvMRcSxAKVVbkptrFpnn81i
 djFDO/JZTBzgDLnAIx9ViOHk+Zf+K1HS4m3owkHnahbai1fVMuKhxfzPx9p1+63LhaTxt/xrKgz
 5m0R4o7S9pDGDiTauQIC+7JSNNTeIq/u2v98ybKssNZhTfcboLOfiHHkb/OcVz+foJSqL7AhMQO
 xRwd+z+pX9T92liraeNDpFC53F70bxR92owgC+CoabOOO0S9jIkIArrc5kt8R/0F6C24C7bqbgp
 rK+LRKAiMj3ABjPTrfA==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e2d6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=Lp_qtGzt7wxX6MAZbs8A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX2oDG51MS8l4P
 fJGEpd2YLNBIgIAFhxPuCUJTEhNu8rRkeNrFZsT56nxQslxsLOKUT6bT09IaUbPgbPCukjSclJD
 qH4QY0qYogdCb4gjCA6Q+oSxzT7jGmc=
X-Proofpoint-ORIG-GUID: OfEkMEVONlvkXvgsx5mORraWyqddAyFo
X-Proofpoint-GUID: OfEkMEVONlvkXvgsx5mORraWyqddAyFo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

Hi Steven,

On 04-12-2026 17:27, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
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

We tested the v6 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.


[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v6/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag:cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
