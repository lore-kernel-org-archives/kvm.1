Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626110;
	b=PTHTcKyk7XpHo1eYZA+Yo60+seQzQ1Tty+o0kjG9GqjyidRS+VnHfWiOxvxFDVSIyAtv
	 PWvPA4IxuTTsLujMtfX0Nsvd7DtluOhkQ9AbR6AZvM85cfNzt70wXFeq+m4xuZC7hrgcY
	 q8Lz0AgQ5uLktGn5nMCxy3HIgbGvCCz16M/0QIMvDMWwvI51mbK5F9AGtCq3tpLCeF+zT
	 du4RZEz+oPAAH6q9uoMiSSXEncQAGmh5jv1BYAEuMZOPU6RUCYp9EpB97PrJttVxylIoP
	 yKOJLLdrAqH9Mvswpe67+MR3zxedXxYGTNgnMy5x60vPiX0INM/lUTOJaZ89IA+SyxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626110;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PfuNepdZF5pxmTL+vbNUZoGdk5NrekgYkj/znHLMbfI=;
	b=j4lqc8dWOOLZTkhNSC2DbdJMhTM2TqD1LEc5/QK9Qhef0AOPtHqKiRQMDRGYgGFKDr60
	 BuLcae8JKHtiDOLxLi6m9IRfcKhdO5U6lnfqbHEe0qhOJYZ0sM0dklkkLYahob4wkLLtw
	 cXFLBRP2jctK7YWCW8wrFeiCY+uy/hKdThFvwOxSGWMvuHG01WVt5FtZlEqZDUuE4t01P
	 aEJ3GbbgjJPD1bZoc8t/EdiVqLYJZwUVOYYp0PDIBW6q2/RoR9B9VkNdTsrH588an4QyA
	 wy/Vdbn1QVuMVFTkvjcres7eBYsxogKtZj8iDauyJxIrYmwVtolRrkbpTwfLQSB2CHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XkX3R3Iv;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6D3606A31D;
	Mon,  7 Dec 2026 06:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA6D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XkX3R3Iv
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73U9ks1216451;
	Mon, 7 Dec 2026 06:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=PfuNep
	dZF5pxmTL+vbNUZoGdk5NrekgYkj/znHLMbfI=; b=XkX3R3Ivda7TlNeYZzrnbD
	67KH5dDknt/stJEzsv9/9ViCZYB2aH0nCo3BXNcaYgyPhzUgmD8CFa4a+WnJO2hU
	ZO5uvGpEW2+vPcEy5ARja0d+IVpcBepGm0qJzG0gLE0LLYeptvHce+LW4ubao0Dn
	aH3WHAuNyLv8PRDp2x4LcIKaZ0Fko5t85RC8iKnILlK9+0ZTRDCHS3zspoqYtKo9
	L4m1jNoEU0XaFTEguycA4L44MKEdtb6idF4TrWGwK6PGE5Jrlrg2eaGsveAFjQRz
	JxTnZxut/D0cHspWBLi11xW3R8CnptuBnDUHPL4tUXKMDwMARm7uKkpZlnuVi5IQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42yjtr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:48:11 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73Yb8x1945224;
	Mon, 7 Dec 2026 06:48:10 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxkrcj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:48:10 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B76m6al48955758
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 06:48:06 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 525A32004E;
	Mon,  7 Dec 2026 06:48:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 76C0220043;
	Mon,  7 Dec 2026 06:48:03 +0000 (GMT)
Received: from [9.39.24.68] (unknown [9.39.24.68])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 06:48:03 +0000 (GMT)
Message-ID: <ff840aed-35ff-483d-9eaa-62c9c6fd64d2@linux.ibm.com>
Date: Mon, 7 Dec 2026 12:18:02 +0530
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
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
To: Gautam Menghani <gautam@linux.ibm.com>, maddy@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, atrajeev@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261203133921.1080661-1-gautam@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX5t1TM1lHjrhe
 27Yoqhv+HlEJA5e18mUaAR65lV8yioc4E8O8oiVTQu9l0yfx24Qc/LXJdiKhIaaEMz490E5l+fA
 qh7j31Ny1mnXDXJrLxanWykrgyC4eKhITlzfKRhI3yaq1V8xoF2WzUCAqrmTP1N7XrjCf824loa
 Qd64BV/zETLyrfxflN7LWHxr4asq/f5ihxEEu4WEqjsy2gNRLipbMzV4ctQ6zBB64Lo74ACE2UQ
 tRJ6bD3xGMxGfLQsuvp9+4EXjaEO92cE2pWjzTrn33NOPKM+8uilC1W1ejKHJnOFXf9Fx4YwTKp
 Q0rwkHAA6sRc4B1ADIHe4o+nziHhuqBc3/IprplBPierqzWAiIxsnRC4UFUSwaCQlyDVbWPkSuU
 gQxzsHzJqaSZ5KvZDG8vBMyU9YZz8yXqFnX2Mz0JMhO42t9NdlK6aPHp+TAcaYlDiBlkHJSrcmx
 coAaX7FK87kgylY31fQ==
X-Proofpoint-GUID: SPu_eIpJUHDI2LFbnR6YaBSD1zZnH2J-
X-Proofpoint-ORIG-GUID: MMe5x2BAmIgkLOom0qrsGE_uN1zCFSHo
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1656ab cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=mHLjjSLm-yrrmZWMWi0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfXy36dZR/wk74A
 ykZx4TAxMHnYzpFoscEXq14Nr76lNXojnllMmqdkFfdvTQUi81AOZjniPYlrDunj8rE8AOR+m26
 Io3gF617Pnb8Ps4NSOrxXRIFG02Fe/Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070015



On 12/3/26 7:09 PM, Gautam Menghani wrote:
> The tracepoints for hcall entry/exit currently dump the numeric opcode,
> which is hard to decipher.
> 
>   # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>   # perf script | head -n 2
>   qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
>   qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148
> 
> Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
> 
>   # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>   # perf script | head -n 2
>   swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=H_RTAS
>   swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=H_RTAS retval=0
> 
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
