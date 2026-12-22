Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937207;
	b=bCUCu30pDdhm5UsHXEbf5WV9PP/B1DF57yHso4CngecV/WfJqjyrrjjDhR8nSOZmyXE9
	 zixPEHDFDIyVVfKHxcGzkem9E6rlrl4TRb1rLOkx07zKA81P22s2fPicgsRxpPJL+IEV5
	 t1Gd4CIBWCwtWeVncMbj9/BISDj0kuDyDl1b4RPHiUlgsIA6Fjo9P3gYJYcco+z3Lxgs7
	 5fJMpeoZinqKaGvytAHfqr4vEExu9HOgZu4wNyh0SowdMgHtciuC3PzeaF7R01YPY19Ee
	 Vh20D4GxB5/Hl1+TAzerqJFwmDYoybNieD3I8uxqyx27ZelXgcX/JGFX1tPuZLQ4lIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=reRqrE9zTwFIq9/nyvlOasKn5zlrRqZQ2m5FhJ5QtDU=;
	b=x86eAqeXC0r5OLf/qnTb6aSVzkNNZZH+pnElnf/PwBydIJXTqPGnere3ydUEvbWfuGW+
	 POPZ+5a2g22ebspdO9TgBReqVBMN69yPjKnam8y4WFA7kjLv0qKCcgb/TlmVbEw0O1IMt
	 2twwd9VATv3HOsczDCVqL3r+IVylAAPbULcVjeta7i4PRwZqTMunELI3RWaRa29VPxDe2
	 GrfPUDeLkrswW7mB7OAkRB8IipYh6LKEENoAjUsUqDIvbYEo1wBspwx20ovWKQTAo8rc4
	 52KLL8ua6PsFKn9QtnorRREMqp+7racM2uj12fxWnO0WqPW0JwkAIjOPRq+K7hIR/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IzpoIy1G;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CD0606A337;
	Tue, 22 Dec 2026 11:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CD0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IzpoIy1G
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9UNHK210433;
	Tue, 22 Dec 2026 10:59:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=reRqrE
	9zTwFIq9/nyvlOasKn5zlrRqZQ2m5FhJ5QtDU=; b=IzpoIy1GEHQ2tLC6uAd5KA
	hM5E0Q5ltTERrQxRuRLMul5bp5XUpd8tXVI3qwoSciPxxf24qJuhF93YhV7lkIHS
	r1MbwsMJ9JbZDwkOxd/7qVCx4mqgx0M1lN0dSHsLmD0jLu7Xv7VY6gxqDfBrHYLl
	egIEa7VFJW14lPdgsysRdnlfVsr1BdVmc7A4AIHvvu5Xr7V1scYM+dwgbxMamtfV
	jkRvhG8nZCAiElaK1QSvPLaBrfY6DWlWn2YXYT67pe/8SQHaE5wWfDQ56J3pXCFf
	ss6MIgJPPYuSdIGdxATWhT7AuLfnGQXVb4kXdYdX58eIRAfDYAOieZFn4HmJqS9Q
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp55kwp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 10:59:48 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9JQC03624129;
	Tue, 22 Dec 2026 10:59:47 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg07cd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 10:59:47 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMAxjxn30999290
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 10:59:45 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7792C58059;
	Tue, 22 Dec 2026 10:59:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0FB7A58057;
	Tue, 22 Dec 2026 10:59:35 +0000 (GMT)
Received: from [9.124.210.80] (unknown [9.124.210.80])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 10:59:34 +0000 (GMT)
Message-ID: <807b065f-6547-40bf-9415-b8d34893c2b3@linux.ibm.com>
Date: Tue, 22 Dec 2026 16:29:32 +0530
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
Subject: Re: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE
 v2 IOMMU support
To: Alex Williamson <alex@shazbot.org>
Cc: David Matlack <dmatlack@google.com>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling
 <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Vipin Sharma <vipinsh@google.com>,
        Raghavendra Rao Ananta <rananta@google.com>,
        Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>,
        Josh Hilke <jrhilke@google.com>,
        Shivaprasad G Bhat <sbhat@linux.ibm.com>,
        Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, llvm@lists.linux.dev,
        linuxppc-dev@lists.ozlabs.org, Amit Machhiwal <amachhiw@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221080635.07eba344@shazbot.org>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <20261221080635.07eba344@shazbot.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX52mzK7UQ8F47
 qcPbaStiMlAI0H4aw8qUS82fs0S8ii4Yji5qDCtYodI+iRybI0a0eyXG6NdsqruTrjqzHmqqCgj
 yT349UNyRfBwAhzgfZxnrVuTsEW6G6U=
X-Proofpoint-GUID: mGYtnHeGaDwhJhK6gnXyvXOzisxlO0Ki
X-Proofpoint-ORIG-GUID: Uzui2a2GMjY37YhpQ7ZPCDZpYwLOO-hl
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2a5824 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=r1p2_3pzAAAA:8 a=VnNF1IyMAAAA:8 a=gEGDliU_q3EmOijQ77gA:9 a=QEXdDO2ut3YA:10
 a=r_pkcD-q9-ctt7trBg_g:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX2FHn65ZPU5gt
 Qpbd26CppyK1WBLQt9qxb26SMo/7BSyn7/kvJ8xc+ZUR+Yk9tu/jnbonpIjpZqGieq5YYVL9NzT
 AIkNxJwSBpLxXOD9BPcuDuO8pvlfKFFxBs3M3KMQA0OrrhtL7oRXtHl80i7IyM2bMgFGkQ+Fg+n
 AwqZQrtwb2b3THS31Rwjuqi6ghidnZlGLFIIKR+zgExA6MCnXYduQljbBuv0CgzZyeNoZ5DQavF
 oyqwLkGQxPR6aXkZvid/FWTqUFlbqRBX+KWcZkqA2jFzS9mM/hu2gsUvr0BH2qvYsLw8yAGRgMb
 2wlVuLMzDX5aEAikHSbRstj4XLvClgkrndWLaa6ZKL2RYQNkee5i/oK5ColmLUqX8QoVoDE1xgH
 FBAzYzz9pnQ3h7J9NT97WpFyF3xxHU2lwa09tHvGYcL0KUUAug5Q0W+fC8Czt3vMcDNnWjXH8k7
 D2KiNT+8wCcgUsOp8tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027

Hi Alex,

Thanks for the feedback.

On 21/12/26 8:36 PM, Alex Williamson wrote:
> On Mon, 21 Dec 2026 20:00:54 +0530
> Narayana Murty N <nnmlinux@linux.ibm.com> wrote:
> 
>> The VFIO selftests currently build only for arm64 and x86, and use
>> iommufd as the default IOMMU backend. PowerPC hosts using the sPAPR TCE
>> IOMMU require the legacy VFIO group interface and memory registration
>> before DMA mapping, and the VFIO device cdev interface is not available
>> with CONFIG_SPAPR_TCE_IOMMU. The DMA address space is a default window
>> plus optional dynamic DMA windows (DDW) that userspace creates and
>> removes.
>>
>> This series makes the selftests build and run on 64-bit PowerPC, adds
>> the sPAPR TCE v2 mode of the legacy VFIO container to libvfio, and
>> tests its window and mapping handling. The existing Type1 and iommufd
>> modes remain supported, and variants that a host cannot use are skipped.
> 
> TBH, I don't see why we should bother with this.  SPAPR needs to move to
> IOMMUFD, legacy support will eventually be phased out, we can't even
> get SPAPR support for patches proposed on list[1][2].  I can't see any
> reason to add 2500 more lines of code for something we're already
> failing to maintain or advance.  Thanks,
> 

I agree that moving sPAPR to IOMMUFD is the way forward, and it is a
work in progress.

The motivation behind this series is to provide regression coverage
for the existing implementation rather than extend the legacy VFIO
interface. As we rework the underlying PowerPC VFIO-SPAPR infrastructure,
these tests would help ensure that existing configurations do not
regress and provide a baseline for IOMMUFD compatibility testing.

I understand the concern about the additional code. The intent
is to reuse the common selftest infrastructure for
IOMMUFD testing, while the legacy-specific tests can eventually be
retired along with the corresponding interface.

> Alex
> 
> [1]https://lore.kernel.org/all/20261204102826.6541bfc6@shazbot.org/
> [2]https://lore.kernel.org/all/20261204101403.6ab8973b@shazbot.org/

These two patches went out of tracking due to people being away on
december vacation. Thanks for pointing to them, will get back.

Thanks,
Narayana Murty

