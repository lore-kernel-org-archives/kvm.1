Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665739;
	b=ebHThfc63kn6NRb5Qq1PEbUJfAeQo2sZ2eeTxHWZ+3B/R2Xx6yjcK5/i7NJIlmJsztVQ
	 Dlkv3vWABS083h/eRcRuz+GlUX8+DjW1CQPgho/A9k0HvzRYyanHs1uZTsvgFu5dEFBun
	 tszfICN0ktrbcwT6dLAF8K7FAAhH40k7NZj0kNthLxOeyWpxmHAUB+uiPXwxczTynxOpU
	 JtyZzRX9ghKb4D69fRnuJ6OG7t/TBm7XkY4v0yJhzKKIBdNyzHPoB0TV4ExL4bdAprGdD
	 rymfvAolsn4c5Jij93H2U1DrB8wGCDlMJHgGyYUqu2YNqHGPhBbUKIdci/3r4xD0CRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
	b=kr7Q2m5dcRlQIXoHRmWSHPCx7PRJOhBibXlqMTorNedjALlHPqL0WK7iCchzWi+fY51n
	 7XR/2mJivAIeumIeCh4yTpXjkxBfGLpv1wlaFh/aRuUZuOK6ThnDBjEz42+43DEZtG2gg
	 STx0/xGF80tCnqv0HrWGD6/6cd6j6HUBxh9kzuuGI4LOug6GeJh+6nZWJEhHtttclUaxZ
	 cie+t15pgbDerddf6Qz0kC+b0Fng6Fxs0SCocJ4Frraw8L/OMiWRHy98sVBQ4HuOVRKEu
	 nH/pUdFMH85fqFhUaur3SATDGC94PSGSUznZNY4edb0OI8I/cwkqMtOVsY3P+QlPhug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W3nEz/FH";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3B8606A330
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 17:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3nEz/FH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVZd83695198
	for <kvm@vger.kernel.org>; Mon, 7 Dec 2026 17:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=; b=E3zHSQPw7R27L1VG
	x+++mTvNuONo012TCIMsH0OvTkh+MjSTQmFjn9qbYKcNRmDNkiSBMIHPv+qfZn6n
	dyl+krukd7yHCaXGguWyULCzVhrOqhqKH2J6nBZM3HX7p2YjU4ocfIgIAHUBeqbu
	0/gvAKaXgQj50Y9wpiwa2GpmiZ4O9kZO7qAaN3Gk0Jn3yMJJfD979EOwEZ8bpdV7
	W1gbbo89FltX0OOdnqE0JChBZoG2WZqO9ICcELiQVzm/z7/SZZTJSZyv308HkxIG
	hzBxM3NNW3TldX2bfdgB37vfRgv2wuJ8Aj57r4GwBynDwn/De5Vz9tZbInfgy0sv
	0unScg==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtaua4q4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 17:48:57 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8633b750a18so3587a34.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 09:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665737; x=1797270537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=W3nEz/FH57Nw7JzRB1qZvzlxG8NMNCa6JpUzwa/ngx5d9pVVYi7KiASnGNbQW6KAul
         MZmnHJe4p9T7ZSpwDnPA5ctdNcIK6qKP74WBNmqLoyB7c+tDFN7vaPIl4C6YO8LPZW5U
         rOStz2gxsyGGhU9xjEltwBegVdAIM2oCsoZyGnFxzcpwpnpcgIX+8j1h4XidR/0EnfG8
         GlSIin2O8soiBxe6YMy9R7FT+rYuvgo6xjvSeIa7Q8elw2pbLE8F3A06L4yzXWjs6TWr
         J4am9NNKtgL/iGacw70dFGTCEROahKQDZO+LiTA93m4JHKjXbyb2Ac+9lj/GOA9jJFlP
         HZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665737; x=1797270537;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=pyYWLWfYYNm96ZSbqEAd9B5PKDVHnpdPGwnHO7hWEAGltLtxFrtMX+Hi+dE+xH+IWG
         AJ6vF4nYxMJph93VkrneswV9y1I160yS8+VvCX1GcgTAJUWH2mm8CLCU3hXClhJC7HBU
         u9o0ckiTsh6zp3KXTcDIubvmMs80/HD9UURzhHicaiBvTF5whovR+r7V+TOgXZPbIBil
         7u3YOS1vNJyvzHIrmeKgqJmIXvKKe8etdBJ57Ql3ygSqzz8+llURZm2ixOVtRGPLPH47
         sVeyizopSsk+SQC5KKBClGWVEtIBXOHD6uA1sO4qqzvX5eCYSEbUJYnluQP0ywS44HoU
         f+UQ==
X-Gm-Message-State: APuU4Z/UXJplUN0rvO6tvm/zA85bFXFzFc56YmBQTejMz0EYP/thkCVr
	eoj4EhVLqAsGAIbuTS9bReBKqNfjfDnKsKzt/84gPjuhY8mKjToS1DCJiqYFqtbaY5qLHUwK4cI
	RwAVDPRTMZZVTwnOEDrr36uvmtECnCvYtdP7PcLWmsLiUF0jmMR8mV2U=
X-Gm-Gg: AZFdTZc2qgwxxTylaqhBWkg0PxFCGLfZ/LFBaWuDA0K1TLaqhChvmd9wvcYEc+nCS6g
	6A7xG7tc7ESM8/AAyIY82kNA2FA/Eg3Po25ayDzJdDKbcNC5QHYyu38pvJS2pxy/5JrLjKEHnar
	keNvnUKCQE+FIyZ6v3pk8BtDBa8ij38Zo7RCm8osfm3LdrxlRYNsGzPDujRDCuRNSB4zrTbjezD
	eYDQeRsIGk5JMvZ4gKd68nSHn5envUub4vj+e3q4/aWnKKZmBdnXqFrGvitF4TApQJv4SSMWJtf
	tgtwC3+VfyQ8JlTmh5gi/cVZsmKIfOypCfQ+hIgWF+fk5061Bk9y6+ohxbQRKaFGAb4KkdxiQO+
	/iX1OTq9oKqeMc+2OYR/gsl5cTK6ixLbL1EE5c10ZkKHFHzzs1L0rhZ/zsetuLU09fvDxVAJK
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661958eaf.88.1796665737385;
        Mon, 07 Dec 2026 09:48:57 -0800 (PST)
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661926eaf.88.1796665736869;
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ccbd5sm10580814eaf.5.2026.12.07.09.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Date: Mon, 7 Dec 2026 09:48:52 -0800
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
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 03/11] KVM: arm64: Dispatch stage-2 destruction by VM
 flavor
Message-ID: <20261207094852.00004788@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-4-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-4-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX7uBi/jy6SYHC
 BryCOqTYcuXMzACVjQHvKFgKDJtquTs7J0rkHXnPe30qOmYeRnuED7n26ykQH+QzOBmJfvPSZr6
 LpTVWY9EP+iQ+6yYfxib+nnJwZHRBho=
X-Proofpoint-ORIG-GUID: DT6Gde87QgaOpAddBvbLKca_UyZC5-kP
X-Proofpoint-GUID: DT6Gde87QgaOpAddBvbLKca_UyZC5-kP
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16f18a cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=6sauSU7HKS4tPATi3bIA:9 a=CjuIK1q_8ugA:10
 a=EyFUmsFV_t8cxB2kMr4A:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXzxRlps+f5SqR
 17T6BwHhuNNf8ffRCqKzvEoTl5cDi1FJ1YURni9Oi4J01eiMXR6xZu/8XQXrKrMxin6T30vMcqu
 yGr3w9dPfCdIS5x3Au+L3dmGqgXzZKdNvali+VTTON2C47ODrIAXiFBzBflKL3uRmonceyS1QTS
 o0358KxuiHe0Iab/5RFAelXz6Hz/o87ryqsSuT0o33JBbJCex88Ej8o3wT2/0z7V8CRWSD+mw8P
 ooVeS2xL97zhKFHqQzDiMd1Ye8n8Rt2vxyR6ZFVU0tdkx1viU/8aXQ2+3iT4YWYNSN6FfJOh+hX
 tImLKYqoA763fI+/lVqLPowxqBbCIOZFcvaz+1zNTkE9bVCHqIQGIam17HEpa7VDMwm5YpwRju2
 gS+eWm2hCvGYAJryKQOV6XX5hBNX8lbvac6fzI8xX9fsQ2i8sYiSLyufaWowaBXE33tXvqJaaRy
 Dj0Yi9QWo3XmMu4jLgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070060

On Fri,  4 Dec 2026 11:57:10 +0000
Steven Price <steven.price@arm.com> wrote:

> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Steven Price <steven.price@arm.com>
Seems like a reasonable refactor to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
