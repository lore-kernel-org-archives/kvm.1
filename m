Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791180;
	b=gF7cuWIso5K9F8qeFuY89vwJrsYY7dOCrJ74ahdFUVGbv3YaQrdx9gD/I19ZIVou/LY8
	 EvaA0N7tKIIoxJ4EZ0k0YFuEy+T7bzXYlJa1BqtaeDxQl5JSBPKAwFcwTIf99oCElBGYp
	 nkSew5AVmXQ8fSC2TMe4c97Ljo3DfGyFcPuyd1TwOALbl1avY6oCVV4xqWHG7pXAh+CDm
	 CeAv0RwmhMkXlW1h6jpQLY6H8jrgr0ITgVh+0sd84mYT1PvjTPJtCTLWbGHvZ83U/O2l7
	 VdOPUTp2VDSvcEBgs1R9v7U/X1vD+4kzi/xVhWIBNhDt0mqw/aWhSFdSWlEvi0EUitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=naVM7ghvXrg5O5W9HN490tVnkftFoKMqnPvsXiTIZGE=;
	b=cgod2iwD5ZW7oAb0lWGypE6fbKICAyRn6cguhf4o/IJckSpzo1Z4a5Ge9OeXkPFRyxEW
	 8WqzVRz71aOav/OV+45NYI2y2U0V0Z0K5NicFGt1sr8Q3m6r1qQgzMnIvrDW+e+3kP43G
	 TEtz8DLK1AMtOgVu576ErnTrpRRrmbQENy0sLCG+a9CJrtL+xDS0AZvNwKlv2atvHItME
	 hbAB6mIbR5V9849SNRH+6otzLH9fXNPOi4i9nERC+cdmizYPVOkw1/ydmBMwykLG8fBk8
	 Gb2uM6usvMjTVqvU7uCfmAoxk8r+W+Bgyg1zTGyEBpPn3iFRy/95rEeXPZ70ebWFtaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XxzfcjEe;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C37606A31F;
	Fri,  1 Jan 2027 08:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XxzfcjEe
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 70170Tg33246151;
	Fri, 1 Jan 2027 08:12:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=naVM7ghvXrg5O5W9HN490tVnkftFoK
	MqnPvsXiTIZGE=; b=XxzfcjEezsitlnAKxz26DKhv1axeWE6mtPnk9h+jD7vqYm
	5gcu8sX8aJxeXCG9xfz3C6x1Fv2Hu2yGWC3kCpoSVKG3axpafAEnZBbU7RGXNn2u
	dQTti728Z/PBzY07sGt8LLZrI8FpwoqhRvQbaVcc2e5RqlRGUjtx1HxmnZWH1fL/
	2lhVblyVKnkOKutoDsng7TovG9mkMjeVNiNAo4q2HEBEL6LKZMdYsU8eyosPFhI3
	tPWaeh6cAdCTJ2xVcYCNFvc9Q/TQzTVXOsRM9LvSc718wtCa2/ECQIdWtNfBQbRh
	zKbZWuEJuYPtEuRwj619JITXYxdAVj9yO0N3Q76g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30j4k0t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 08:12:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 7016nO9Y295873;
	Fri, 1 Jan 2027 08:12:58 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jx4yr8hus-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 08:12:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 7018CvPV19857968
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 08:12:57 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3497858056;
	Fri,  1 Jan 2027 08:12:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D69D458052;
	Fri,  1 Jan 2027 08:12:55 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown [9.39.27.61])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  1 Jan 2027 08:12:55 +0000 (GMT)
Date: Fri, 1 Jan 2027 13:42:52 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v3 3/3] KVM: PPC: Book3s HV: Ensure reliable usage of
 latency counters
Message-ID: <azdfoAfiQHewcMxA@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261106153136.330165-1-gautam@linux.ibm.com>
 <20261106153136.330165-4-gautam@linux.ibm.com>
 <sashiko-outbox-201736@kernel.org>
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
In-Reply-To: <sashiko-outbox-201736@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAzMSBTYWx0ZWRfXy0yg/BKPBfH2
 IRwHZqUHF4cvlNQKhC3nNl9BU7DHaLxctVcr6jJsPtgFY6olTMJYPt3aSZa6BjpR5CU2SeCtzox
 d1KvvXVXCJ6ZZXvr3MxeAzipnZWpC70=
X-Proofpoint-GUID: 73D-mdo8Lk7z0sX0Sfca6ZWCNtv3oR5L
X-Proofpoint-ORIG-GUID: 73D-mdo8Lk7z0sX0Sfca6ZWCNtv3oR5L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAzMSBTYWx0ZWRfX6JEV0FHBNzOJ
 JR0aebBRp+npaPuBz6SHGwParZk6iOYqQOQGUTE3MZwQBv72KOAZdNyjWxbe8FFqwkHj906DVxt
 /ZcxD/cJk5CbDG3PjRBrawAREq/t7teD+IzL+p4CyzRm/BSn8LsCykMNfUt+5OTcjSAuyOxlhiX
 ENDGDm1gpgPcNLuIk2FvxL/vaRAAL3r9H5TE28NttNpNO4AOZb0kmDJ9qredoxbEzlqVRyinqky
 kpH/mpgJ1JKj7mMAO5PwjKp4la7sONKPgDGruU35grMqYizz04Tu1VIZ0V4De5pjkgd757S6DR8
 i8bZAQCOkPGpTZrSKnfE8Mzq2wZG2a8XadaqGepT7+bUG8IgWc9OGjWbMajFgvT1a9aBNiG2xDd
 YmfMyUJBklDAXsRwwb5a4ISrh4aC53wrCiPhOr/TCRDmpimEgrJKHE92fR4+K9BgOiOpdM9lMnR
 EIXR5C2ld/TNP4k7G2g==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b37600a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=6Ty1A5fuvr88wd2YzMgA:9 a=CjuIK1q_8ugA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010031

On Fri, Nov 06, 2026 at 03:50:26PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: PPC: Book3S HV: u8 overflow in
>   kvmhv_set_l2_counters_status()
> - [Medium] KVM: PPC: Book3S HV: l2_counters_enable underflow across CPU
>   hotplug
> --
> 
> commit c5caaeddc35ba638841a3b81b1767bed8f97a3e3
> Author: Gautam Menghani <gautam@linux.ibm.com>
> 
> KVM: PPC: Book3s HV: Ensure reliable usage of latency counters
> 
> This commit replaces the boolean assignment of l2_counters_enable in
> kvmhv_set_l2_counters_status() with spinlock-protected increments and
> decrements so the kvmppc_vcpu_stats tracepoint and vpa-pmu driver can
> enable VPA latency counters concurrently.
> 
> > diff --git a/arch/powerpc/kvm/book3s_hv.c b/arch/powerpc/kvm/book3s_hv.c
> > index 5fa6f93548add..e1bde3c6b0c4e 100644
> > --- a/arch/powerpc/kvm/book3s_hv.c
> > +++ b/arch/powerpc/kvm/book3s_hv.c
> > @@ -4142,14 +4142,19 @@ int kvmhv_get_l2_counters_status(void)
> >  		get_lppaca()->l2_counters_enable;
> >  }
> >  
> > +static DEFINE_RAW_SPINLOCK(l2_counters_lock);
> >  void kvmhv_set_l2_counters_status(int cpu, bool status)
> >  {
> > +	unsigned long flags;
> > +
> >  	if (!firmware_has_feature(FW_FEATURE_LPAR))
> >  		return;
> > +	raw_spin_lock_irqsave(&l2_counters_lock, flags);
> >  	if (status)
> > -		lppaca_of(cpu).l2_counters_enable = 1;
> > +		lppaca_of(cpu).l2_counters_enable++;
> 
> [Severity: Medium]
> Can lppaca_of(cpu).l2_counters_enable overflow here?
> 
> In struct lppaca, l2_counters_enable is a u8, while vpa_pmu_event_init()
> places no upper bound on how many perf_sw_context events can be opened and
> scheduled on the same CPU via vpa_pmu_add().  When 256 consumers enable
> the counters on one CPU, l2_counters_enable wraps to 0, causing the
> hypervisor to stop accumulating VPA latency counters and
> kvmhv_get_l2_counters_status() to return 0 while active consumers are
> running.

Yes, this is an edge case. Will fix in v4.

> 
> >  	else
> > -		lppaca_of(cpu).l2_counters_enable = 0;
> > +		lppaca_of(cpu).l2_counters_enable--;
> > +	raw_spin_unlock_irqrestore(&l2_counters_lock, flags);
> >  }
> >  EXPORT_SYMBOL(kvmhv_set_l2_counters_status);
> 
> [Severity: Medium]
> Could lppaca_of(cpu).l2_counters_enable underflow across CPU hotplug?
> 
> kvmhv_counters_tracepoint_regfunc() and
> kvmhv_counters_tracepoint_unregfunc() both iterate over
> for_each_present_cpu(cpu) without CPU hotplug callbacks:
> 
> arch/powerpc/kvm/book3s_hv.c:kvmhv_counters_tracepoint_regfunc() {
> 	for_each_present_cpu(cpu) {
> 		kvmhv_set_l2_counters_status(cpu, true);
> 	}
> 	return 0;
> }
> 
> If a CPU is hot-added via pseries_add_processor() while the
> kvmppc_vcpu_stats tracepoint is enabled, disabling the tracepoint
> decrements l2_counters_enable on that CPU from 0 to 255 (or drops an
> active vpa_pmu event's reference), leaving the VPA counters enabled after
> all users exit.  Conversely, hot-removing a CPU while the tracepoint is
> active skips the decrement on that CPU when the tracepoint is later
> disabled.

No, cpus cannot be hotplugged / hotunplugged in the host if an LPAR has KVM enabled.
So this scenario will never arise.
