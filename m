Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673184;
	b=sRaTEHS9OyDYzbmyRn6Hb96trOnP3BnYGQyeC/IThzpT3tA2vRdHaSSjivwA/DysVEmk
	 4OqxJsCeSR3AZerBQ2SJvJQ/fSlaQ1dwf6wb19RYvhT9vDCbPjBM8au8Ou4subr3zUJJ8
	 Vx8hBUO9ZxGDkBjlLwo3vqQg31+MSle0LGPKcSc+oeVWmado64dIgPY5Wk6AqvPlHBw5D
	 UUR8yUkaenHTrxC2hdiyJcNOSqYOBa53Va61Huv8HWIKPnQe4J0SvjNpHwS3MBby3iY7c
	 DLQIDj8DQWEKWOgFDHrFzCEhNYvpnv3Z6eHOs1TRO69QFgaPN9d29pWEBV+5WKLhBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
	b=U6qwjQT/FiRgKK3bsgEw2jTpptIyN0Sl+RrC9GexZ8TXbCJZ0NLuhvKDbt/SaRQHNch7
	 cO8aJoY9WsF9ZFtqMizauCBZBDFoJF4/FD1TQItzo9f3NAWjcXViPYcqd3Sx387EQP0Ay
	 x3rUY/FOFwE6+oz/KfIJSCxp9OTUiOg6q06xNTw/h7LrALE2TxZLZJHrfBN6slUa9xUWI
	 EVbWvutN8yl2snxGyc7RwK5j+G5SbGphxHVcDzR8EG4Gcrz9b3N6eqNO44ELWLuGpCkwG
	 w0mA0XAKXwcxDVNk/i9azbJo5dv2X8+Fa801ESnMG0DO462kQvA7xJ7W2IWURlm+oEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BIsd4VHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ro0wdRpQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4E4606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BIsd4VHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ro0wdRpQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWFFg472576
	for <kvm@vger.kernel.org>; Mon, 7 Dec 2026 19:53:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=; b=BIsd4VHLe4YZ7vwy
	fFy13orJ+tjfml3NYGdljI+6WBszX5hiJIa3GSxjZT1JGy5N7yTe2Tu//Yd5VHGq
	eBrcOtQg/LiztXEiDzVohqksonVA0rBIE4vyY/7yakUEepv0k06TLNEOEJbPKCLd
	VNJRTIYK4MZwHn2IQF+nscVPrmFhqH4mt8Fzc99phXXa7KqRX/m6keb2KNTaOR9q
	C8AyxUl5WOwIyy4OaajuXx7ys8t/GeZAtyTkpNAfxcFiAmmbj7Q4XRo/uOWLk3Jg
	K+Gm9KDXPDY8wpaoemX11yAZDAD3bAbKBrjxGhQHZQbX8a22fsD04nfPukM0bUqm
	vR07BQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh2cdt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 19:53:02 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so6984999c88.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 11:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673182; x=1797277982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
        b=Ro0wdRpQCMMUbxCH9mFle2IRhciG1UZL3AOuSqUHupG89/hM2n9s+AnPUGDpKOrXWd
         gWuyzlbgvimlqto3TxDZQgry3JYk+RSbLE10TwL1KS/sG8k7go0IHD3a3JniCwQyJNwZ
         Ph/TEfwo5BaNfBjJGHIJzfnfN+Gsg3JEm3UvHQP89LuBiMS18lOX/nR6qUQm0eLjY3VR
         Dbobz20TNOZZqvVdgBCoFkqI+H/PDQ6F1IPC01Wn/vlMW+oeGgSIr3fCtqNwzPLmFFip
         9BxX8mj4vM9Cp7+YtdpL3utTW1Gx0eQdftWMktZ9h0G4CKvGP19siEZ36Ps29hA6HaQf
         3GYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673182; x=1797277982;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
        b=XqVjndry9qUzQyxTS7q60WoF5e0r0uXc3XFcciGB6ACjlSdaYMAm9HQ+hs4yUehrej
         v+FppJylg55lGTkaVMsunwooDCfXOSfz6w8nHVNk4VWBX3aEbDxse3aZ5mzCtJdKOlh+
         Cc/dN+2Kqh5WRmiluz5/OuylrdPjomKpQ/vfpxBrqKxRP80WW/NqNWsnFX4wIUc6Nqop
         p2CXil7ZXT/obN4JQadWLq3G+rX76qG7PZbBJcCBB6q+fh/aglDxY3Hzoqeit7tVJpys
         NrIqwjSGx1Gw2NcvLpJChq5zKykNqYOrR9jsHnlKogGRc3H/24R4w+gMyGJWTasolEIq
         BHbA==
X-Gm-Message-State: APuU4Z+uEH8WbFdDbdyrXb8F4OahKoRwHBzrDrsQOlYzpYBMXtUmmISZ
	owUBA/BflRGu5Ec3iiRypi45plANcu9g9GgmYcfJb/jH1MNUwVXUezDz2z0eTsh4p0l20K9qRas
	wGP4eVDDNp9mphrVGKBoNi1xdrqqsSAVA0LJC8/Tt5e34mJZOaRT1OFA=
X-Gm-Gg: AZFdTZeisv8NAqJNaYIKgNCJRRMWtEzRQfh/f3m6EVjnt4pGrbPxbBupmWqJ2ggZjJN
	mFNBq3qltBsZX9L4ZxXWaCVW+IwStBvYIS9TbXne1BAwcglvaEGeUrQyJpKesBHX6P+sU4gQ5Jf
	iizwI4JphWYgGc+esdzqqpSEdM8YfbSrPaKrYdlf66qFKU+jX6oX+kB/e0jltKgBiYh9L7F53Z4
	DuAXN+Er9oU4yNikhnCpFwqf3yBH19MacnRnra3apyLDwp2QyYOmzfp4cfc4BxlYBcWBZ/d2NDY
	yf2QHHNbYFdHkQjhezEyuVMCDHfZW1U/6E56+V1YU+kJQyW6Oo/skTUCNAKDZrioFxlPuEE/+FE
	VZpmv+FdihRGO6ANnjv8hyjFo5iPDOmW4c7HhxDN0t9oqBcMZJzD4YLDD2sBiHTDZPY/IAZqz
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr10895494c88.34.1796673181639;
        Mon, 07 Dec 2026 11:53:01 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr10895449c88.34.1796673180896;
        Mon, 07 Dec 2026 11:53:00 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm36981763c88.2.2026.12.07.11.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:53:00 -0800 (PST)
Date: Mon, 7 Dec 2026 11:52:51 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, WeiLin.Chang@arm.com
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Suzuki K Poulose
 <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc
 Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse
 <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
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
        Vishal Annapurve <vannapurve@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>, abhishek.gupta@oss.qualcomm.com,
        Venkata Rao
 Kakani <venkata.kakani@oss.qualcomm.com>
Subject: Re: [PATCH v6 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Message-ID: <20261207115251.00007d88@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-12-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-12-steven.price@arm.com>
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
X-Proofpoint-GUID: 8HbKY5tgWu2YgIT-sYvMFfPKu3CLtFs6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX7wPCp+F2kUJQ
 qnSeJ8RkYlD6BIybsUyTUVyUg8HHp5GBoQzS/USIpXW7zpOk+lUvGLBNMjrLaVx8iRhdBp59KCd
 u8p+Dlv2hEo+T183Ovrr9Ns5n5CEeL8=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b170e9e cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=aDL7SARVeSkY3_eHlVQA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfXyB5yGW4pTh8N
 P016tchucIzxCqWl8eY/8sAeTJJdNn9ErifaeVfKuhY5A7gNcyGocUGXYx/eHgkZVMF0mwvwdHT
 M3o4xKLp+4xfeFikZKrSwvAsLFoLi3g3rIl9zv87Gs2L2kiwQ4kvNPewFrOvRpi3WsPaQcIVWBu
 cUTgj4KWLoYR/8U0UUl4s/wlon39zHHOzO7hTf5obaHsfdXXhUkQKpqbWwfy/oWFlovB4xHyXKX
 +moAIykjdjsKEb9cnpNdLLDXchQrrKv2XdDQo6cLhG8Z+zDBPfVPn1a98W6m/1lttv1yRYce/TD
 Q/TN1oB6mcarfU/i9LPYioiv15S82N0iDdpwIhi2ckLVz2fIMR4fSQtcwtcoNLA4QqrxKA8T/O8
 PQzR6pq9Ydh8PxTt+M89XbiCBl4fZ4Yz0sHLMsKGojralRB5mu65MNBx97/HWybyYzDXA0WXqfe
 DAiIxnGbZW1hhwzVfJQ==
X-Proofpoint-ORIG-GUID: 8HbKY5tgWu2YgIT-sYvMFfPKu3CLtFs6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

On Fri,  4 Dec 2026 11:57:18 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Register the Realm stage-2 MMU operations now that the RMM mapping
> and unmapping helpers are available. Route unmapping through the
> RMM, and use the Realm-specific fault handler for Realm memory faults.
> 
> The RMM handles TLB invalidation when stage-2 mappings change, so
> the host has no separate TLB flush to perform. Realm stage-2 does
> not support access flags, including for shared IPAs.
> 
> Realm teardown destroys non-root RTTs through RMI, so the Realm
> stage-2 destruction callback frees only the root RTT pages.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


Anyhow, I'd been meaning to find time to look at this set for a while
but am glad to say it looks to be in a pretty good state.

Hopefully others agree and next cycle we can all move on to the next one
patch set.

I checked with my colleagues earlier who confirmed we've been testing several
versions of this series. Hopefully they should confirm with an appropriate
tested-by tag. You can take this as an informal 'looks good' to us in
the meantime!

Jonathan

