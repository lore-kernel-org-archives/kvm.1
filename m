Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906234;
	b=M1t3JU60ODrJ+iweYJkJ6iTWb17LxOrUIfy2i2pdLh468DM7Z3MOXCQiYruCm+mxDWOq
	 2EiKkQFUvjQUfwcphYUB4EDykJbxZ7o9Scpwq3ZGLNrb+K6bzS8HVCxahhThjmPAHzvJ6
	 Zchbv0D5DSEBBSB8eiJTK0ibmQ8VzQMg401Uk4I1q8MxpmVcfixGxl8mlMwxLg/ATk5gj
	 tvKDNOZQhDLpyX76Bs/LIhMqQhkHz3n1wVS6Qtwoo4euLUFDZCw+6B1kuxoFij9dHs5BJ
	 OKd3Vbivvcr9Jegm3e/XdEIXU8xHdIkQWqGfCeJIE7G8HGbK1IhUSVK9bf/m5dPNs+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
	b=vq22zd/chb8jGLZzfoWSozRfJ8NAgluGHZCI9fnrRzWlMagzKGmgTP6MOkRsmyieCGWA
	 DXgVFQvevyPsJffZuy6gawQpDfFTAfigD+8gwSU50l5V1BJ4S2tq3KFjdjiiUpEvrNbM3
	 UDGCYcaFCFWDLudqI8V3frrBWDUVfEJay73B4umPHcVt4bZdmpDZyrtfmPbRneDHAyHUg
	 sHnVaqiz3/ZlTnM5WYVfWpZKFelp/yX6q282RR9HamZQC36Zv5/CyxIO999H67zYdtazX
	 Lfe+vglP01wHISXYORG6E1EzvJqd47fBhd+GxHGcusL+H962dpAjRTRSu4s5M+tNo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLc3OoAc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgaAX857;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C879A606A329
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 12:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C879A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLc3OoAc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgaAX857
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAIqrk2396798
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 12:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=b/eCGruRH5suPZS2b1kpCMOF
	bwvorP6v9VbvnD1ZHEI=; b=GLc3OoAcJ5V3p0cOXiuvjQ6VW7z3G3tNXfukaXc0
	y83Z5HmFfxPC3CJ6ZbJGwmRyiJP+RlvlmHGn+FLm58W1GDWw7pdEaOlURu01dEGu
	A+8/NYf/LJhs+VjJMTxXOdfbU5fA0M6nZ3yZIsknGheQ/Wr4BXCdt49GMqlC/04r
	qzlW/qNRqS2Ckc8rO+n3/Q1s5Hy6bNre7uPkgltekQCS/YG6PRW1jGTpnVlrJkqi
	wlBcKi8d/3aKUlJBVYARN3h0/q3ilwUrazXLko6pmD4qy4EGN1J+oHWuUKKq/PTR
	TJq4AEGHbem2+XWAOZJcYncW/UnGWyFfLIq+mv/I4hYWzA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9pb4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 12:37:12 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso381568241.2
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 04:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906231; x=1797511031; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
        b=NgaAX857kZsyGhs9EPMnfEVZiie1Yw/lmBaBBYsGeJBTuJiDg4++biwK5LiURbbjpJ
         YorfIU8yI+FlpYuFolMPbhjF2EsOcby1/p0hmhGFILbExV9+IeZ4WrQFkPqOqGknWPp3
         ZnJIEmggsbl5F3XIQIbWw6qKoKGZIm+M1s3bOTab1YvbXbHzWjj0J6nNCVqTO2vX7Wvc
         nBKnmFOAr1+529b1w9V5tN7gpjAhdfFb74zKQjraQTs4d1haLU0bE9UuVOX9oJ85bt9w
         ktxqZN3cCRVJECJaWNBcijbcE5Uf0w3DcoSBuGFKKxJyuxKX4B9/7SJmSvC/kBRsPhjN
         sVrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906231; x=1797511031;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
        b=AYE8S7HShpdF7yjWck07tG2OIR4hOCVLIIS1lajVSmA43nV5c+IMY0+vSGNWGylt91
         nGJUT4TYLySJDjsMpJ5upwrt+m0D1zO98ptbuSGyr70KImEm4Du6K1aT1EEBW7pbjLMA
         gsMd0cO1W2wRSypFIUCmVuKDGuRgobmi7ZAFsGYxSwdat36H8AywMITgbS9jkkMV2VZe
         RpCtTt3xg05MRtBecRSCvXL+J08GpEm8+OdFfB3+MXhVvmrufb3sGeYFcKEs9RqNPYg5
         x1YDdEcufM99XtnCxa5Z8h8I8W2E84jAPIfO3MyOrvybFevaVfmGaE8Gg4lwjNjP3SGN
         MTsQ==
X-Forwarded-Encrypted: i=1; AL+hErHTdwoTNLJd/i4SckxMauMxFIRw1gOHfpM59/ZEzghc8xDkxIxWFR832T0QVo4hJVg+EeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwYS0ETXlqfx7Zx3ldxerv78Iq+T09fNN9/W72nd/UpFq7XD0W
	Zv0G/eDYWhnbnHHvb3d2EtrjKdJF32j/yrM/V0vGcpIanUWbM/Ogs7nXlXVPo8TBkRZBq48jASl
	3zEvYSBYd1jDQeTm/DkvXiEAqOdmZIosbCaqvXGzobA5ZspVOF+FHin4=
X-Gm-Gg: AZFdTZc7BuAeYyH4htHM9eefdzyF7PdpCjF/ol2sRr8i0AM5/Y4EonpqMQQjfxhX+Tx
	opmSZ6ps6r4ANUVlGdl3E273pY06KiE0572G5kKgd4IBvhqJKgobLKbgNch3P6bD+CEF4eSkO12
	2onsohvYLjMnTDKNZ6bLQiOz6tDgCJzR0/13sctXNh6lICpzhCpC2XBG89QtFEIGD2dwKbS0aby
	VsonxmpNSgm+o8wD1Qx6i22kY23c15m/YMwNRJtZRJ+sdPfiWIG4Zc2whi4YXWI1xU8JMncZzyf
	HaNabZW6jWibQVDHVYn3dmf/A89WJ82ssh8qk/NF4M1ND+ZRISEcBbPq1vDT4JjHifGM/cfCXMq
	02tDYRklK7mspjOy8IRMloJV0ua01MPiVnObeSuOVRPuStMIAHqRR9tvw9b0=
X-Received: by 2002:a05:6102:6f09:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7db48ae02c3mr2532392137.3.1796906231067;
        Thu, 10 Dec 2026 04:37:11 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7db48ae02c3mr2532378137.3.1796906230483;
        Thu, 10 Dec 2026 04:37:10 -0800 (PST)
Received: from localhost ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm13343174f8f.58.2026.12.10.04.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:37:09 -0800 (PST)
Date: Thu, 10 Dec 2026 12:37:08 +0000
From: Karim Manaouil <karim.manaouil@oss.qualcomm.com>
To: Ackerley Tng <ackerleytng@google.com>
Cc: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org,
        pavan.kondeti@oss.qualcomm.com
Subject: Re: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10
 (2h earlier!)
Message-ID: <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
References: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfX8mheLL4ZhkMr
 10GUKoUrbVeYf47kzFrd5Vjx1gdUCuqCvcgwBP44baiIcCAHuuApEe/a2lR7oK3Jmmk9UcQtImi
 OgIh4i4eKQkph43jMjAhKDDr9765f4CBOIm28iGBuEAZ3fNKv7CsvipyE+vtGXywsBdfMLkGLca
 DtY8eY829mTSjDWgiZHB0ONU0TL9hGBNWbMOfvezKH80OvcNaZE2v3ThtV7k+fQu2pnRI9CeFDa
 oRQQnwOUpK08852vpXDrsTwY7I3H5x6bvBeBuDxQKpmewuHSAkiEx+7wEcraBfhGhsNK0MWRRkE
 /nLtxRho/NxL1xcpFvBoyPmSZVT8l+ZLzzqU0H1Ka3Nn1rDV+xcxBfj9EHC3THmJmzBqIAnK6vU
 i8ip05QOEdol0iTnJqA+/fe713VHbfBiw//hTxKtRS7Nk83dNfJoeB1oCoOatC7fBP+bYP0Q5Hv
 6qCkv2+V54NcNXNOH9g==
X-Proofpoint-ORIG-GUID: ciwmvHTKRPJe3NJwj6NzEKQO5MfxkcYo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfXy15AoDlHutaR
 yDjg5KRopsUoUuYOK8i1HT7FZhYS4yXlQhPCo3aKpN6fIoPZjIowOqJ0JQ3kUujadoO6k0Sgwwu
 eEPXAd1a0Ct5kHNmgUH4Ul364POdE2I=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a9cf8 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=1XWaLZrsAAAA:8 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=KKAkSRfTAAAA:8
 a=VPRbO8Fi7tUjrvps1UwA:9 a=CjuIK1q_8ugA:10 a=1WsBpfsz9X-RYQiigVTh:22
 a=TjNXssC_j7lpFel5tvFf:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: ciwmvHTKRPJe3NJwj6NzEKQO5MfxkcYo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100050

On Wed, Dec 09, 2026 at 07:02:15AM -0800, Ackerley Tng wrote:
> Hi,
> 
> Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
> 2026-12-10.
> 
> Please note that tomorrow's call will be *2 hours earlier* than the
> usual slot:
> 
>  - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
>  - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
>  - 10:00 - 11:00 PM CST (China, GMT+08:00)
> 
> On our agenda:
> 
>  - Plan for TDX huge pages (Yan Zhao from Intel)
> 
> We'll be using the following Google Meet:
> https://meet.google.com/wxp-wtju-jzw
> 
> The meeting notes can be found at [1], where we also link recordings and
> collect current guest_memfd upstream proposals. If you want a Google
> calendar invitation that also covers all future meetings, just write me
> or David a mail.
> 
> To put something to discuss onto the agenda, reply to this mail or add
> them to the "Topics/questions for next meeting(s)" section in the
> meeting notes as a comment.

Hello Ackerley,

We are interested in resuming the Gunyah upstreaming efforts [1,2,3,4].
In particular, how can Gunyah become a consumer of guest_memfd. Me and
potentially Pavan (CC'd) will be in the meeting today to discuss the way
forward.

[1] https://lore.kernel.org/all/20240222-gunyah-v17-0-1e9da6763d38@quicinc.com/
[2] https://lore.kernel.org/all/20240829-guest-memfd-lib-v2-0-b9afc1ff3656@quicinc.com/
[3] https://lore.kernel.org/all/20240618-exclusive-gup-v1-0-30472a19c5d1@quicinc.com/
[4] https://lore.kernel.org/all/20250424141341.841734-1-karim.manaouil@linaro.org/

Thanks
Karim
