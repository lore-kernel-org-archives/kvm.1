Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886132;
	b=mp2msHEIsHbLpkR6DQfO3ics8IZ0THNXwa+360ZFRgfkA20/3HUHIJC95rlapVLyMh23
	 H3qVdeAXO1YczAWXx5JgJ8hpZfvmLag6bZ6d3ftABV4OHYEJrevg1E071jeoLPWAcOME5
	 6KX32/EjEkEAybdG/Y4KHXqjYMIPw5thJhw7KsQGraDWQ7GONvVVQ+EAsXyHMtkJR0WKY
	 9uu9QF0E4mPrJmXqXCfLS/SsWnCzyuvujyF+CCvre1brXyyp2kBLlCkVslR2dqBZLJWU4
	 UVGtbvnAlB24+j0QYdu7E2yL1IkWy+kW53beNVNLclwkcFqF5tazM3Gnh53zdfjCGBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QiHOW5Jt+x16XC2ieaF+HYeJ41/SzRp+5l4DPziGP6s=;
	b=yN45Cnpdqr/SUpZCqhzsef6E+zRtJEfS4kTQCQmTrW8KCv9rNCYAe7U1GmuH3/L8B+s9
	 DcNSIitLgGNbnbcv2btOT08ffk8C8oC7SE2lNSVfUBnYtuSjp1DLZGUAPypLHfMGYyqK4
	 f+sRvGJeIPDWm3XPFavcrkZ7LquoWZLqBJtAn6PGBAwkWqSOo2vAHIBgAIDUMZqhGH+YB
	 w50/56MkBgoDYAffkngbVmN7ejGlPpZksyvXeMx+raM426Xb14acB0HUgphxFyyDiO5Xj
	 wZKkRB7IMGQN2GJhq+0S14Yszj1q7VEE0TRc5ZSir64ng017S7DQTdqoQCbrNiAN25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X98rtnfJ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F878606A680
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 07:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F878606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X98rtnfJ
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MuePu3494977;
	Thu, 10 Dec 2026 06:59:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=QiHOW5
	Jt+x16XC2ieaF+HYeJ41/SzRp+5l4DPziGP6s=; b=X98rtnfJF/NwosKai2q2+A
	/4CcAIyPTxvtH2v7YE/AgSQyn73h+qZaudeE2t+eLU5Gdatsaor/V0lhDF5UALqh
	CLbvUtau2Nj2YPeT8cpkbB6LJcM64mXfl17PTJ63QIfDhkkeHf8hrfhDjjyERuEC
	UEFNvjcxm5Gg2M1lpZP6m23r+eqeQMAq6YD576A3sp8/OcCTDpRmsOH7Wm5ESWaa
	UeSH/yXPT59jpsRfg9VLW7GGD/qeJd3f/3i4f/cfgcSW5dR3kaslacgjSZNjwtXf
	gGFhz5G4z/WLZk9Zf09x5iFCjm7Zs2BW74gPdhls/xsZlRUR0g/2LnqoG/otDeNg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qmdtf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:59:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22QNU3523609;
	Thu, 10 Dec 2026 06:59:55 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurtmu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:59:55 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6x1r629098728
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:59:01 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 70B2C5805C;
	Thu, 10 Dec 2026 06:59:54 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7DEEC58058;
	Thu, 10 Dec 2026 06:59:48 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:59:48 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: npiggin@gmail.com, mpe@ellerman.id.au, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com, hollisb@us.ibm.com,
        avi@redhat.com, yu.liu@freescale.com,
        Haoxiang Li <haoxiang_li2024@163.com>
Cc: kvm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] KVM: PPC: Fix a memory leak in kvmppc_e500_init()
Date: Thu, 10 Dec 2026 12:29:46 +0530
Message-ID: <179688591764.472712.9149717183997824807.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202091701.9062-1-haoxiang_li2024@163.com>
References: <20261202091701.9062-1-haoxiang_li2024@163.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 5hf8HmyRho0sjt43kEKSHl_cJsq-Jrey
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX9OxmO5+5tR9R
 SwYaWhwyCEVhGXVXVt2rlffudnOzWu2evjTsY4VoZEpQfFT0Iu0qrSf/hIXFzPBB1wJY4vmrsLH
 9IcdIKjGNeOEZtlu4vtUA8wt8RxcxqjPrYaZkHPB8fSqLKZ3dKXL1R1bEKCgzZrJGLHQu5kfBXi
 aSj4UJzoSg9GeHk5yWMUsj+PwhebwNnYyN0gUQ9EsVqy6HmSsyUPpPGEsWKv6cOx3qtCKq5BKUl
 UcwDQvGnHOGURCdPJxKyaOIdmVg/+MQWuX9EFcouh1kDKm47d1S/QEKouXcgLuF5jXp5r5v/Njp
 QVljKZuv9EK9q7381k7DnvlThfcZE9x3s7zBXDO/KNbU8VSNcEaDXX+L5HDZN02QAVrtckzIhmO
 ISPkFAm7SciKt3cdhUuz1/Wcg9gh8oLb7ApM50UFS/QGPjcv9dJyuISEdON/7aeo3S/XboC2EuH
 JE/a0IFkB5KsSKcg53w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX13rs/URja05L
 QpY7kM7WJnUt6BFkt0u8X+KtmJLrhOEeYqj0VZL9kPoRgzMMqyMLRTg7oseCj6nEez+8SzNSm2L
 7Xsv4XB67QrCmGYXAsxhU4j5fDQDjko=
X-Proofpoint-GUID: 53c-p0TA0UkAeSAePPPkYCiMZiJP_clK
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a4dec cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=kXUi7gpmu497MhX9SfUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100027

On Wed, 02 Dec 2026 17:17:01 +0800, Haoxiang Li wrote:
> kvmppc_booke_init() allocates pages for the Book E exception
> handlers. If the kvm_init() call fails, kvmppc_e500_init()
> returns without freeing those pages. Free the pages on this
> error path.
> 
> 

Applied to powerpc/next.

[1/1] KVM: PPC: Fix a memory leak in kvmppc_e500_init()
      https://git.kernel.org/powerpc/c/b25681ba764f7a8761c25b0e1da995c24e1c4366

cheers
