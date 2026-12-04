Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370854;
	b=MhMzJVym/C1CL3KOSTU5vFfYiAFVDt4k7Wv7Ymc6azDmEZ1aPnJ+Pr/OjGe8ucvgOWvP
	 Aye39cT10zeQXuToourb9A16FjLJzgiWp1q4tIvwu0eFG0zYcH6BkXjEiuY/8Gr4lXrxo
	 jW521Lk1CalUWRm9SBTQ8nYtv59LuQr7IVH/vSNPqqxb1eLe0/gewg/O0fFh7tkUj9vUp
	 L1rr8qbXqW+kl5ukU7VFXr8zLQh+BB3B1egZnIwR71bErbSVtPI84qC8cBiwm7kQ11vhu
	 z51T8JKEGxnp7NITeEE9Wq6k3Z+BKndk98U7UcgOLcaMDlO4ZoH5mbugI8bokwZSiCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EMq0jUifTTUtOlYa4fczBC09HhAQuoSfz95CV0EcdOw=;
	b=nX3Ga/7SenUlahv7RJ5pnA/7OykasxKUw9j74Kr7BIUM1nedTmkjAADFvPInlojBji5v
	 J4M1qQLOT12i78JdcFqt5p2rYHimL9e/8vzdmdh799V/8HTxU9cFra3jlvZdunJcSb4US
	 niSIrn1CEsJskrs3xKEdV/3pAA0wapiByct6qa/gqN+F7phD18FuH0G06EOYM+5sH4snb
	 Dx2kVEILQOOOicG8E5LPwFkrfa1RN6d+NilBRqzMYI0VLPfIxhvi9OIr5vRSwpirVhAdY
	 e1FnxKGTMwrRCyO0NiRwqhS0Yb7mUFGOAnEt/z4OAHPoxEwE2LJpaPx3iSlWjBIzrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=o10Mh8Qt;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45EF606A332
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 07:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45EF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=o10Mh8Qt
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZN2H002492;
	Fri, 4 Dec 2026 07:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=EMq0jU
	ifTTUtOlYa4fczBC09HhAQuoSfz95CV0EcdOw=; b=o10Mh8Qtq7IIidv5kzZKvm
	7XqfnuZb1pVrh3kOyy8EGYgMDiG8rVWqi7FLmN5OnV1tFL434F5MA6LZFvMFxgUk
	kV0zZ/pI1VaUOraS0YhvqeKwH8rRab+lwSH7Ob8JfdvI0xPdYmUPeHzTN0zqArZz
	huh1/0tuvOgaKr+c3930DDlu6iXA+SLIqsOzVl60oNAGm2jSLz1st0u94E5WxGDU
	3iDVAMHdBu23Lw93fVZpqa8WIsdKcpSXkCVVYjg7MAKT7yEsPOv0wUo0Ti3BY222
	UK6vJfiq6a29aCrj43t0StbDsOB4xCJVLAC60Z1nm0jerNPcBtP4GrZT0iX5+IzA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghrcnc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 07:54:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46JKbM204049;
	Fri, 4 Dec 2026 07:54:03 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9s85q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 07:54:03 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B47s2uT28705380
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 07:54:02 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67F4E5805F;
	Fri,  4 Dec 2026 07:54:02 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8DDA35805C;
	Fri,  4 Dec 2026 07:54:00 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown [9.123.6.5])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 07:54:00 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:23:53 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev, linuxppc-dev@lists.ozlabs.org
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
Message-ID: <axJxSMHDlFWncWcU@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
 <sashiko-outbox-247887@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-247887@kernel.org>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12719b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=W5yr0EmiGWTyoiOtASkA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfXzbaPNKihnu0j
 HQnzg4YUec9NLxNaLPWNLj6cNOdO+COUBaLjBelzY8b9+bXlMSBBEAVT/xdHn5IAhQ5NauOVn0H
 F3C120Ni9+LKRPFek1NyfoK1y1JJb6o=
X-Proofpoint-ORIG-GUID: vGxoq-blLlP8W9-OovLMSU4wYDYXjbwr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX6Ydg/x9R0UyY
 VpL2vGxvYTWLp+hDO5tEMuJsRjvFYTNxlVwkULkhkpuoyFZUDudgleBxK1NDrSMbrKoM73ycGAT
 dUPa8YczikzgA1Hu8v1OKgIq+kKW1R1pb0cHs1cigvaobiPTrsnroqla/lZS6Qy3Ud/O5TYF7Bl
 jCsFowFjTWfwR63+Vuqzmn+XL4hqXGEEnAswXno8T6truVcwJHByoiWuO3lK1pO68qDDPeD7eq9
 Q/Ek/sUsU7PJG1UBmrvP52P6GMYtCy0gh41eFSL7tM2Rr0zQkNuEfgn63mDQAzMNHBrntn2mrmn
 PB5YhVactITR4N8GCyrIiRkMkjmUFIqno2Ldl9uEkbtCMGr/tIoSp346P619hgAUPF1H4L6q3kq
 fSNcS/8lIFQJGNpiVuuDJx7r8DMoLbqHeAQA9pHBwXOuC1BPlQZ0Er7oaQl1rtyiegF0Rn8Dv/N
 bPaq9sTYvlsFunRmI8Q==
X-Proofpoint-GUID: vGxoq-blLlP8W9-OovLMSU4wYDYXjbwr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040030

On Thu, Dec 03, 2026 at 01:48:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] powerpc/trace: commit message claims kvm_hcall_exit uses
>   HCALL_TRACE_SYMBOLS
> --
> 
> commit c7596bdb09134592e46dab4bcefc6922c9babf92
> Author: Gautam Menghani <gautam@linux.ibm.com>
> 
> powerpc/trace: Print hcall names instead of opcode
> 
> This commit moves the hcall opcode-to-name mapping into a shared header so
> powerpc:hcall_entry, powerpc:hcall_exit, and kvm_hv:kvm_hcall_enter print
> symbolic hcall names.
> 
> > Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> > and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
> 
> [Severity: Low]
> Should this refer to kvm_hv:kvm_hcall_enter instead of
> kvm_hv:kvm_hcall_{enter/exit}?
> 
> In arch/powerpc/kvm/trace_hv.h, only kvm_hcall_enter is updated to use
> HCALL_TRACE_SYMBOLS.  kvm_hcall_exit is unchanged and only prints ret and
> hcall_rc using kvm_trace_symbol_kvmret and kvm_trace_symbol_hcall_rc, not the
> hcall name.
> 

Yes that is intended, since the kvm_hv:kvm_hcall_exit tracepoint does
not print the hcall name. See below

       CPU 0/KVM    5564 [025] 65671.342902: kvm_hv:kvm_hcall_enter: VCPU 0: hcall=H_XIRR GPR4-7=0xff,0xc000000005e97a70,0x3faae0000,0xc000000005e56800
       CPU 0/KVM    5564 [025] 65671.342916:  kvm_hv:kvm_hcall_exit: VCPU 0: ret=RESUME_GUEST hcall_rc=H_SUCCESS
       CPU 0/KVM    5564 [025] 65671.342995: kvm_hv:kvm_hcall_enter: VCPU 0: hcall=H_EOI GPR4-7=0xff001200,0xffffb6a9,0x1,0x1200
       CPU 0/KVM    5564 [025] 65671.342999:  kvm_hv:kvm_hcall_exit: VCPU 0: ret=RESUME_GUEST hcall_rc=H_SUCCESS


> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203133921.1080661-1-gautam@linux.ibm.com?part=1
