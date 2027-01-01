Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791065;
	b=vefESwW60SRtJ1X9xC6idypEVi8gvBk6APISiEiFiokCqikTyToabYEtSELx+n1wgPlY
	 hbJcypJlyeRtV1RsDVZaf7FU90+Lonc4FcoPEd93nkHPi+RZab16zzOcBIPvQxXzpoN8f
	 ruSt4EGhw3WLhX/dZGXi7pmXMTxWm5glmiiCvC+SgRTXQRgMGcxtGG8JboP+ymlEOcNDm
	 WhJFem/DnzzLlO5Vhojt1ntBmZmRL29CkrTB1VsgULeiY9VZ/TKMtjJu6ZLT3Ra6ciSw9
	 /oTVKM7lfKKnvKSvGNbQJT5kTBXfsoQblDrnS1ZFaxxyJVP3WlYGOS42jyLQWcPY08Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZX7VAhe5gVP8B1WD8osdeANDW3c4FOLqoJj7ljaxqWE=;
	b=ABA9OLIWOeA3F20euFWObjpJxrLAayHhZsxqhCgE4ocIHX4Cuep+26tjo4NrLJ2HcoVB
	 az8alOFcJgKXXosrOyJo+y6DnEKItOoyf79FQhcdykw2X3CUkFDgTG5E1baIt9dE15juP
	 ekCHMORcPAoElwV1vkfaBsE9Mgqd76llqYImmUQ5Ds+pIDzHk+w7i144Wqu3dtI18yjCl
	 +BiJeWEe+KtBsjROkIGE+Llk7k58h1rqVt0ex+EVlqlwPzr+0DKbWcvjv6QixmsNIh32x
	 XuIaW1K1M6PEfr/JHOGgdtyFnjAQluAvBdO3yFDpE+UOt891wFSKa+aRkkIb5zT6iow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fn5W3WjE;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE8F606A31F;
	Fri,  1 Jan 2027 08:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fn5W3WjE
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 70170Hi63189625;
	Fri, 1 Jan 2027 08:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ZX7VAhe5gVP8B1WD8osdeANDW3c4FO
	LqoJj7ljaxqWE=; b=fn5W3WjEL0x0UJtvlEdUEMTPJPX8NMuhRWzonipnjMJogX
	AREcJM6h7LX+bz/M2WOm6S5VCdpSgEcuu6bKuSAC5XoOIwR7Yl+9wZJvw/SFjtMH
	gakSxswSfivQ6sEyq275a9xK/wkJ1X37FGzTkv6w9rKUtt9uKfeOVgDWQfEx2RGn
	OaDsmA7Zq9B+QC1WOWvMZxWlz1NvphRaBOyQyEJ/Ezy8T3IKHTWYTkEtwS/c9ZCP
	/H5rv/Ow++fBuGyUSW1lf6BjNA4jwUw7TF3MYq83xe24eSYG+a0CkBV4TVuQSR5F
	RWm6/hs/0YUpbCXRBjFrcMyfbHzUVaF8H6u9Hm9g==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a4mne3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 08:10:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 70170Vup2827845;
	Fri, 1 Jan 2027 08:10:57 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7cjr5cn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 08:10:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 7018Atlc36176154
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 08:10:55 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A04858063;
	Fri,  1 Jan 2027 08:10:54 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6331B58056;
	Fri,  1 Jan 2027 08:10:53 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown [9.39.27.61])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  1 Jan 2027 08:10:53 +0000 (GMT)
Date: Fri, 1 Jan 2027 13:40:49 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v3 2/3] powerpc/perf: Update prev_count of event to get
 accurate values
Message-ID: <azdfaxPa7XvIovJD@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261106153136.330165-1-gautam@linux.ibm.com>
 <20261106153136.330165-3-gautam@linux.ibm.com>
 <sashiko-outbox-201715@kernel.org>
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
In-Reply-To: <sashiko-outbox-201715@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAzMSBTYWx0ZWRfX/QS2gT7wziqI
 WxlmhDxksVhEMY6OzX5UovDzxR23/f/Muo63E6jWWN2ifikpvFneM1cBs9LPpbJaoiDX0K/oWku
 CE243FgJRWR+2nw2LLywoGyy4RPKcj0bKGZqULiVvm7aldJgjwo3bDOdD4Sc9sJfLPcrQiwp1Z6
 N4C8r/nADVz3/HfNce0ZHe4wVBFFmF209rdtyvmigu+h+ziM4kCVcUCsVNgxwlTDbJpVCt/DzU/
 p2E1FGionyK1CY9xtH14gOnpySusxdOsgCOMZneoHXFX6bvAYRnfRDYNG/fPQRhdBadxsutbdU1
 BiQ3a2UEUOtiCzAbT3XPROEIKBk0nqOCa3XzQTUlwbe+ba7C6SCg5euosu7FVP7q4+GNoTARJ0r
 fbx4D3eZ6glQ1MDadK9TQX6OVkXpfo3uLVS1CKcnX6/cWGG9BR4prWXyxgblKNoO3HkUn4AzFpj
 KHCjz8Ql4KOqn82i/OQ==
X-Proofpoint-GUID: pCS-sb5ce3EIVSqgOuLYVkLslWMB20jw
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b375f91 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=2sZJuFfe44l2p38JSIgA:9 a=CjuIK1q_8ugA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: pCS-sb5ce3EIVSqgOuLYVkLslWMB20jw
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAzMSBTYWx0ZWRfX0DyDP2hbJUSo
 WgP+MiXib9BCPO298DXLod1yBIRYQFaYTW4fS9pxXe79Rw/QN3fxpo3LmTLAX8NeE1yFG0pi84x
 b+nZRUPmuk1lymx4ZGTkDoxGC7aJkvE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 adultscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010031

On Fri, Nov 06, 2026 at 03:40:07PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] powerpc/perf: dead store to prev_data from local64_read() in
>   vpa_pmu_read()
> --
> 
> commit e6b6a01ca205d4ad136547505bcf1dcf984b82ba
> Author: Gautam Menghani <gautam@linux.ibm.com>
> 
> powerpc/perf: Update prev_count of event to get accurate values
> 
> This commit updates event->hw.prev_count in vpa_pmu_read() using
> local64_xchg() so that consecutive counter reads accumulate only the delta
> since the last read.
> 
> > diff --git a/arch/powerpc/perf/vpa-pmu.c b/arch/powerpc/perf/vpa-pmu.c
> > index 01d9196fcb0f6..3296877eb317b 100644
> > --- a/arch/powerpc/perf/vpa-pmu.c
> > +++ b/arch/powerpc/perf/vpa-pmu.c
> > @@ -132,6 +132,7 @@ static void vpa_pmu_read(struct perf_event *event)
> >  
> >  	prev_data = local64_read(&event->hw.prev_count);
> >  	new_data = get_counter_data(event);
> > +	prev_data = local64_xchg(&event->hw.prev_count, new_data);
> 
> [Severity: Low]
> Can the earlier local64_read(&event->hw.prev_count) call be dropped now
> that local64_xchg() unconditionally overwrites prev_data before it is
> used?  Because local64_read() expands to a volatile READ_ONCE() load, the
> compiler cannot elide the redundant read on every vpa_pmu_read() call.
> 

Yes that's valid. Will fix in v4.
