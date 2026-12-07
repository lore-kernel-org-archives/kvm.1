Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670340;
	b=LyvpqFgKEIyqG5t5BmnhQfHGOe01xtQOxULozYEZ7wv40BxRuHclh32LtdwD7tFdXTdd
	 zCWskcuzy5abRLlSXg662zg5piFd1I9jBd/6gGZlFJQ+Ta/dl6J8BGXm4Y86ebsrmO9Gs
	 hpQAou+7XfgaQFQjTCqrMU177b7CLBRLKcrhd9PQY+gXK+/bMbRQfR5OrsFicacLMjBsg
	 3GvLp6mmt+9m+Tt6NwEr3crm4tfvGT9Ib9EiELYaRE0NIPn668CGkt5qNEU631If9IXLo
	 VOJD8N0vWk5ZsQdjdrZY2gMcZnoKQk8wIIEDaOnfA1HBQtY30SdCE01PFDnP/87q/pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
	b=bz5a3QD+LgejgGL33+zN5O/jVmlfxalaYUgl7XbPQ6GIFGHrudbUF7ZOc19zXy9mkC0u
	 CUaT45FC5LZ2EVwADA3ABfIYXL648XOfY5EQITrCDraf0D3bVNjuBRc1ysyfFi02SRhzJ
	 hbYd3ofRWYlWD2+qXeYgOJPvOyqBiwPzdxDnbEY/EyE3FSXcQt+eBvyG9TnyTdwgEOQCu
	 ZZAuBPKRx5ANVqv3Vb4aO+gPcIK3wJBTKC991RYfG8s/YQsDcaJhzirBVU0axUpX4TNAb
	 07Fz9+ERxMkWo/RR4JvdoTR5hJQ+e+pO85UQ7DYV/lGspi666H3oXNr1OktlGc6h91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhYZYXHA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A15E606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A15E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhYZYXHA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0LPL2562533
	for <kvm@vger.kernel.org>; Mon, 7 Dec 2026 19:05:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=; b=hWkUCphEcvmcvJ5D
	2BX4wh1Okv7fy6Hl7QV0+O1WLgOf/tUU2SlWqwP3PdmCGeHapUwS2NbgD+nfQZcl
	VlpwzydrlMbaJ3X79yWznF/M1c2uEt11ueShBuI10O5RzmzQmJl3g1F8KT1xqff1
	Xg1llCiYKm6mnN1UJ1QFT1eOqJurUVWElSEqI1JayGRsivBG1NxqrBUqQp/mIGRX
	gapA5ThHT0jGppQgcuojpnv0/j/lSreYhVn26q3FhdjxCC5iNuRhLCxbczOPMYLL
	J1KvlSZqknMWCcCGDHxZjkYiC+cBT2Ll5oXz5wv3PknAITakoE/zKJ3x6e7qP5GE
	X7En3w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vsnxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 19:05:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso34815435ad.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 11:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670337; x=1797275137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=XhYZYXHAWOgbYJPyDU8habGTExOwAD82hF9a7e0H7n67kjaG1zsddci07wE987CC28
         YNBr4AgLZN+ZUX5Jf5glU6JMvV+dwnEVRJjoQdQhHOn5+Sia4FY1ZCRgbeOCTx9FMrkt
         zEbb7mjIno3NGIbbKtRy79culkRM0ggOmm+V9Hz3G5Xr3mOuB+NXMLuDpnrGZgzXR4O2
         pGsXlxQF+8j9Ebj8VM7ghnQQ+sgG+nfhrFCtCD/3+AyHk01e+T8fHtSvKp6xZ1n1qsLt
         iAzYGWlCcnJhjpCaC6XFxfLu5e9D0GwcZ8xG2LUG/YVZDwujf62r4bQDnTCkhYRG9hF/
         q3hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670337; x=1797275137;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=rAgOaIjdLJzoADzycjU4AKKBRGrT9DbHSIC/h6Wuckpwi9l/7wNlQ9MpcZngHfKKlb
         ENoY7EHtXoZvlK/rMRz8E5E2fisPbgUwgWV+n67JvACgH58IZF+LKb20OmdOygeYqiXi
         vGDxct0+vOCv9BjwfgfAlLFdINJK3RAJ4KTnKWtSg177RtVInBiHn/k2NMdSnTPjjsj5
         nAHc+d4PR4yXqntTmS4z21tkRdn0h73bBnT2GHIXdCvoTFh8EFd4+QuFXj1rokmNFkp4
         u/u7idCHUXlv9IcoA4mAxMXt47g3OObqrMCKLUHRmoCNvF+YQutJt6DKrVlOcAjB2Dno
         Sh8Q==
X-Forwarded-Encrypted: i=1; AL+hErGHgZr27tSGUdGcyMsl0I1sYzaffL9cBnO7H62s576xX+nUKj9a1axiK2Svh/YoAuiysiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA+BQ9u+6dHlV/MncNnzl2qw6527QKtoKLITz8sgPepY16fUXq
	WLnPncpTu28BYHmO+VN2FU1McPmtA7s20I/eLHVcxnZlCJEGuIt20ufnwAcVZy7v3+uAjSnXfLI
	VO/gJQVHc4RINK6O3qGQtHqY9t5CkI2jBl8+Q8CP/zkr7UyFi07IPSds=
X-Gm-Gg: AZFdTZdTeY0CFtG8n51aMOL6r23lATDOpKCogYQ2xuOFJsszH7DBbg3lXl9RoQq6wX3
	81KLcBBbxdDWq3VxklWbKC4w7a4VTC+C9RfpTFkkDf5KX+a0/pMkCt1jx1iT0xhkeZA/EzwiKdz
	X93kYE/jWXU1BddxtcqkG+RSilLDhu+zmwvHDDXuepeAQq4Zgen1s0MzeLeRL+iWkgpj6gS6WoD
	XgRxEhulG0nmcKcuvEPUikhwAiW/mImXrmCFwUjv+lBZKrBQFrR3VIfVRb6IZDSE5GEgiQgUDM5
	gc1eNjDOtkcYC5yxKBUpL3/3DYNiDJRdJaNt9tLUI4sTASIbMtxVaFSWrACfK2AYsq/FBCzFrod
	NHcjq9kteoiIBqlXSI9Hv4g/oqHWNOOGQXERIa8ENFVF/x71vmHWfDz4gdsw5qK8j+jkKklOx
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311635ad.35.1796670337363;
        Mon, 07 Dec 2026 11:05:37 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311415ad.35.1796670336960;
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm16837865ad.59.2026.12.07.11.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Date: Mon, 7 Dec 2026 11:05:17 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org
Cc: kvmarm@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver
 Upton <oliver.upton@linux.dev>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey
 Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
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
Subject: Re: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to
 the lower IPA half
Message-ID: <20261207110517.00001ceb@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-8-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-8-steven.price@arm.com>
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
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b170382 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=d8koIlE_4gfH5wxemY0A:9 a=CjuIK1q_8ugA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX8wav0qyxAx9H
 N5yAXcWkGrjDjPPbY/udB++/a28/g9YMzs79hCG2+/MCxKNfdBmRJewhRmO3cWrHxHUTD+KjliS
 xkQ+Ys7lVwaDLldCJQi4FrJRQpAogA6AygA7J1IWjbtRQa5ySG+DouTgb1dXJWeqTaVn4P906X/
 p8Kd/cY0Cjl78VsDSKGyCOyJMJr2YGJETFk15KUxxw9mRgn5g44xyiF06tOzC/YzUuHWeTKq3Zv
 WuR7M2Bzx/zBMhH63ETz1jP3nyJ4m9PvVI0FVMEnyatOJlHOtFWbRKRMmIGh4U7SFa7y1q2oAoK
 7XsK375cZtLjKJ6WQkj/YlgpVOBe66NdY133+IQ+pLhdzmH/VAy3N1sE1m0i4oYlIvdDOvQfFa6
 gVcquxZgizJr6ZGfCTDhLuB/DX6l0dNbjsyBhQZX9V1RtWAEKr7UO7W9vxy6eOR7cWxXRGrmthM
 frKlZ3gOxPFFMcsXOUA==
X-Proofpoint-GUID: -GvITem77JKSdZywGsyJR7FeDFaLpDdx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX6c9yp4Mhfxla
 +j4vaEa7ox9vlYZw3XN5SvEjDyQoSCivro+Nj/Rk69nFGiErsmBVXRTcvqHy+bG4aW+80km39SC
 wOvZ0ap7qkzAIjKwDnkMYstyeP9gu1Q=
X-Proofpoint-ORIG-GUID: -GvITem77JKSdZywGsyJR7FeDFaLpDdx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070065

On Fri,  4 Dec 2026 11:57:14 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
With the change you've already agreed to + ideally wrap a bit
longer in the commit message.  

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


